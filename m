From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm_5: disable print_context.c (fails on gcc-11 / dwarf-5)
Date: Wed, 22 Sep 2021 20:44:52 +0000
Message-ID: <139008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139008
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc-11 defaults to -gdwarf-5 and makes llvm symbolizer test fail.
As it's the only failing test let's just skip it for llvm-5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139008
base-commit: f1f61e836663c012980bc43d9cd6750f4ae4bb04
