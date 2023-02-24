From: "SchrodingerZhu" <SchrodingerZhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ppcg (or isl) with llvm
Date: Fri, 24 Feb 2023 23:12:24 +0000
Message-ID: <218109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218109
X-GitHub-Login: SchrodingerZhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. git clone https://github.com/Meinersbur/ppcg --recursive
2. cd ppcg
3. ./autogen.sh
4. ./configure

### Additional context

![image](https://user-images.githubusercontent.com/20108837/221318752-dc447186-6925-43c0-b743-a131cc3a5ca8.png)

![image](https://user-images.githubusercontent.com/20108837/221318775-0e0a8ea7-f154-45bb-88a6-e1122588e913.png)

### Rationale

I know that is happening but I cannot fix it. Basically the configure uses llvm-config to locale the llvm prefix. However, clang is not in that path.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218109
