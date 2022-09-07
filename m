From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unpaper: fix cross compilation
Date: Wed, 07 Sep 2022 19:43:03 +0000
Message-ID: <190176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190176
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes  #190171 

depend on xsltproc from build system architecture

###### Things done

- `nix build .#unpaper` (changed but still builds ok)
- `nix build .#pkgsCross.aarch64-multiplatform.unpaper` (fixed)
- manually tested some unpaper commands on raspberrypi4 (aarch64)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/190176
base-commit: c82de341a982062be18cafa59a4b341251fdbd27
