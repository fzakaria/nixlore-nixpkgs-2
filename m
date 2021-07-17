From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `llvmPackages_*.llvm.dev`: "include/llvm/Config/config.h" is missing
Date: Sat, 17 Jul 2021 09:20:14 +0000
Message-ID: <130440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130440
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

File "include/llvm/Config/config.h" should be among LLVM headers but it is missing.

"include/llvm/Config/llvm-config.h" is not a replacement
In fact, "include/llvm/Config/config.h" does `#include "llvm-config.h"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130440
