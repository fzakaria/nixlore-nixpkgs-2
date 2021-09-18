From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/lock-kernel-modules: use `udevadm settle`"
Date: Sat, 18 Sep 2021 23:08:40 +0000
Message-ID: <138473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138473
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This reverts commit dc34788a25664926a04393d5f20a266c4a884385,
which is reportedly breaking networking on hardened profiles.

cc: @izorkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138473
base-commit: ed55c1a44435d36eb4e35da67d0f1faa6e423f04
