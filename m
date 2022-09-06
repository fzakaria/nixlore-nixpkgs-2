From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mupdf: fix finding pkg-config under cross-compilation
Date: Tue, 06 Sep 2022 19:56:18 +0000
Message-ID: <190049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190049
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Fixes #190043 

Explicitly set pkg-config to execute in makefile

###### Things done

- `nix build .#mupdf` (still OK)
- `nix build .#pkgsCross.aarch64-multiplatform.mupdf` (fixed)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/190049
base-commit: ab265225e8c1abb533f9d650c3f68a090001ebd0
