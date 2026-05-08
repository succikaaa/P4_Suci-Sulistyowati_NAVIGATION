import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  // URL MockAPI — sudah disesuaikan dengan endpoint kamu
  static const String baseUrl =
      'https://69fc20ebfce564e25917540a.mockapi.io/users';

  // GET - Ambil semua data
  Future<List<UserModel>> fetchUsers() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil data (${response.statusCode})');
    }
  }

  // POST - Kirim data baru ke MockAPI
  Future<UserModel> createUser({
    required String name,
    required String email,
    required String pesan,
  }) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'avatar': '',
        'pesan': pesan,
      }),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal menyimpan data (${response.statusCode})');
    }
  }
}
