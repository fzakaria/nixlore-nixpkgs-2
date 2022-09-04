From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libxslt: fix cross compilation
Date: Sun, 04 Sep 2022 19:20:50 +0000
Message-ID: <189766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189766
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Fixes #189764 

###### Things done

- ✔️ `nix build .#pkgsCross.aarch64-multiplatform.libxslt` (fixed)
- ✔️ `nix build .#libxslt` (no change)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189766
base-commit: 9e9feea97bfa361828ca1a22eebe39e1c6eda6c8
