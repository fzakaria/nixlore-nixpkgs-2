From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang multilib test
Date: Sat, 14 Nov 2020 19:46:36 +0000
Message-ID: <103833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103833
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/130301853

**cc-multilib-test** is failing with **clang** (didn't found any issues about it but I guess most of you are already aware of it)

**To Reproduce**
Steps to reproduce the behavior:
 > 1. checkout master 
 > 2. nix-build -A tests.cc-multilib-clang

**Expected behavior**
Test runs fine.

**Notify maintainers**
@dtzWill 

Maintainer information:
I've been running git bisect for a few hours and this commit seems to be introducing the issue : https://github.com/NixOS/nixpkgs/commit/4a78b2b04f3f63eaf1c29dca12d44d820bb9374a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103833
