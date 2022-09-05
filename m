From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scanbd: fix cross compile configureFlags
Date: Mon, 05 Sep 2022 20:37:57 +0000
Message-ID: <189908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189908
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Fixes #189904 

###### Things done

- nix build .#pkgsCross.aarch64-multiplatform.scanbd (fixed)
- nix build .#scanbd (builds ok - no change)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189908
base-commit: 000ac28e43d2090ba9e7ed84480ef4b33d5f4a25
