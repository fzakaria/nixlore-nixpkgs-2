From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update libclc
Date: Fri, 29 May 2020 20:56:25 +0000
Message-ID: <89187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89187
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

libclc is now part of the [llvm-project](https://github.com/llvm/llvm-project/tree/master/libclc) monorepo. it also has a different build system (cmake or ninja)

i tried to update it, but don't get it to build https://github.com/davidak/nixpkgs/tree/libclc

https://gist.github.com/davidak/55cba0d104cb8b69c58c01ecb9b6bc0d

upstream has a CI where it builds https://github.com/llvm/llvm-project/runs/718659557?check_suite_focus=true

please continue my effort. i hope it will fix the problem with geekbench and opencl

in this turn, it can get included in the LLVM infrastructure https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/llvm

cc @pSub @globin @vcunat @athas @DieGoldeneEnte

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89187
