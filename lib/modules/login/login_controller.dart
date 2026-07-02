import 'package:demo_access_refresh_token_app/core/services/api_service_impl.dart';
import 'package:demo_access_refresh_token_app/models/login/LoginRequest.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final apiService = ApiServiceImpl();

  // Controllers should not be wrapped in .obs
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;

  @override
  void onClose() {
    // Dispose controllers to prevent memory leaks
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<void> onLogin() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty) {
      Get.snackbar("Error", "Username is required");
      return;
    }
    if (password.isEmpty) {
      Get.snackbar("Error", "Password is required");
      return;
    }

    isLoading.value = true;

    try {
      final loginResponse = await apiService.login(
        body: LoginRequest(
          phoneNumber: username,
          password: password,
        ),
      );

      if (loginResponse.accessToken?.isNotEmpty ?? false) {
        Get.snackbar("Success", "Login Successful");
      } else {
        Get.snackbar("Fail", "Login Failed");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
