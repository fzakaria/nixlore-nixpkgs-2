From: "nerdbude" <nerdbude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Can=E2=80=99t_login_as_user_with_LightDM?=
Date: Sun, 03 Jul 2022 14:37:46 +0000
Message-ID: <180016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180016
X-GitHub-Login: nerdbude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### I can’t login as user 

I start my laptop running NixOS 22.05 with LightDM and XMonad. When I want to login as normal user LightDM won’t let me login

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot 
2. login as root 
3. $> lightdm 
4. login as user 
5. enter password 
6. screen turn black 
7. login prompt appear again 

It works fine with root but not with the user. 

Output from journalctl:

![E71A62AA-6621-417F-8EC8-202FB79E2EB2](https://user-images.githubusercontent.com/55981615/177044628-27773670-a7e5-4e06-b718-417a955ad059.jpeg)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180016
