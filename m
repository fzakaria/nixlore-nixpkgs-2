From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/tests/mtp: init"
Date: Mon, 03 Jan 2022 23:03:19 +0000
Message-ID: <153408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153408
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#146084

It should not have been merged, because I have pinned QEMU in the PR by importing Nixpkgs using fetchurl, which is going to upset Hydra.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153408
base-commit: e73774321310040bc211e0e65d5fde2792fad8bd
