From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_llvmPackages/libllvm:_do_not_include_static_archive?= =?utf-8?q?s_when_shared_is_r=E2=80=A6?=
Date: Thu, 03 Mar 2022 11:20:01 +0000
Message-ID: <162607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162607
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces closure size by ~240MiB for LLVM 13, I assume the
others are similar.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162607
base-commit: fade30f7b2a51082bddc20bec756478dad79de6b
