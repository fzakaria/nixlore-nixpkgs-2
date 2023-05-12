From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang UndefinedBehaviorSanitizer does not work
Date: Fri, 12 May 2023 16:01:31 +0000
Message-ID: <231494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231494
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Clang UndefinedBehaviorSanitizer crashes

### Steps To Reproduce
1. Enter a clangStdenv environment
2. Write a C program
3. Compile the C program using clang with `-fsanitize=undefined`

### Expected behavior
The program runs

### Screenshots
![Screenshot from 2023-05-12 17-59-59](https://github.com/NixOS/nixpkgs/assets/48802534/51aaf1ce-eb8d-4533-9e44-7b28c9f983c7)

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0, NixOS, 23.05 (Stoat), 23.05.20230506.897876e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231494
