<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Register</title>
    <style>
        /* 全局重置与基础样式 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #e9ecef;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        /* 注册卡片容器 */
        .register-container {
            background: white;
            padding: 2.5rem;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            width: 100%;
            max-width: 480px;
        }

        .register-container h1 {
            text-align: center;
            color: #343a40;
            margin-bottom: 2rem;
            font-weight: 600;
        }

        /* 表单项样式 */
        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: #495057;
            font-weight: 500;
            font-size: 0.95rem;
        }

        /* 输入框通用样式 */
        .form-group input[type="text"],
        .form-group input[type="password"],
        .form-group input[type="email"] {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid #ced4da;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }

        .form-group input[type="text"]:focus,
        .form-group input[type="password"]:focus,
        .form-group input[type="email"]:focus {
            outline: none;
            border-color: #80bdff;
            box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.25);
        }

        /* 单选按钮组 */
        .radio-group {
            display: flex;
            gap: 1.5rem;
            padding-top: 0.5rem;
        }

        .radio-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .radio-item input[type="radio"] {
            width: auto;
        }

        /* 提交按钮 */
        .btn-register {
            width: 100%;
            padding: 0.75rem;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin-top: 0.5rem;
        }

        .btn-register:hover {
            background-color: #0056b3;
        }

        /* 错误提示样式 */
        .error-text {
            color: #dc3545;
            font-size: 0.85rem;
            margin-top: 0.35rem;
            display: none; /* 默认隐藏，验证失败时显示 */
        }

        /* 输入框错误状态 */
        input.error-border {
            border-color: #dc3545;
        }
    </style>
</head>
<body>
<div class="register-container">
    <h1>User Register</h1>
    <form id="registerForm" action="/week2/hello" method="post">

        <!-- 用户名 -->
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" placeholder="Enter your username">
            <div class="error-text" id="usernameError">Username is required</div>
        </div>

        <!-- 密码 -->
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" placeholder="At least 8 characters">
            <div class="error-text" id="passwordError">Password must be at least 8 characters</div>
        </div>

        <!-- 性别 -->
        <div class="form-group">
            <label>Gender</label>
            <div class="radio-group">
                <div class="radio-item">
                    <input type="radio" id="male" name="gender" value="male" checked>
                    <label for="male">Male</label>
                </div>
                <div class="radio-item">
                    <input type="radio" id="female" name="gender" value="female">
                    <label for="female">Female</label>
                </div>
            </div>
        </div>

        <!-- 邮箱 -->
        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" placeholder="example@mail.com">
            <div class="error-text" id="emailError">Please enter a valid email</div>
        </div>

        <!-- 生日 -->
        <div class="form-group">
            <label for="birthdate">Birthdate (yyyy-dd-mm)</label>
            <input type="text" id="birthdate" name="birthdate" placeholder="1990-01-15">
            <div class="error-text" id="birthdateError">Date format must be yyyy-dd-mm</div>
        </div>

        <!-- 提交按钮 -->
        <button type="submit" class="btn-register">Register</button>
    </form>
</div>

<script>
    const form = document.getElementById('registerForm');

    form.addEventListener('submit', function(e) {
        let isValid = true;

        // 1. 用户名验证
        const username = document.getElementById('username');
        const usernameError = document.getElementById('usernameError');
        if (!username.value.trim()) {
            showError(username, usernameError);
            isValid = false;
        } else {
            hideError(username, usernameError);
        }

        // 2. 密码验证 (至少8位)
        const password = document.getElementById('password');
        const passwordError = document.getElementById('passwordError');
        if (!password.value.trim() || password.value.length < 8) {
            showError(password, passwordError);
            isValid = false;
        } else {
            hideError(password, passwordError);
        }

        // 3. 邮箱验证
        const email = document.getElementById('email');
        const emailError = document.getElementById('emailError');
        const emailReg = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!email.value.trim() || !emailReg.test(email.value)) {
            showError(email, emailError);
            isValid = false;
        } else {
            hideError(email, emailError);
        }

        // 4. 生日验证 (yyyy-dd-mm)
        const birthdate = document.getElementById('birthdate');
        const birthdateError = document.getElementById('birthdateError');
        const birthReg = /^\d{4}-\d{2}-\d{2}$/;
        if (!birthdate.value.trim() || !birthReg.test(birthdate.value)) {
            showError(birthdate, birthdateError);
            isValid = false;
        } else {
            hideError(birthdate, birthdateError);
        }

        // 如果验证失败，阻止表单提交
        if (!isValid) {
            e.preventDefault();
        }
    });

    // 辅助函数：显示错误
    function showError(input, errorElement) {
        input.classList.add('error-border');
        errorElement.style.display = 'block';
    }

    // 辅助函数：隐藏错误
    function hideError(input, errorElement) {
        input.classList.remove('error-border');
        errorElement.style.display = 'none';
    }
</script>
</body>
</html>