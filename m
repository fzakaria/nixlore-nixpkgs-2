From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nix-gitignore: Optimise performance"
Date: Sun, 27 Dec 2020 13:05:00 +0000
Message-ID: <107715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107715
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#106172

This commit reverts ef3ed45c1240197b721f38a01ec48e7dc6e7c179

This change causes issues with negative patterns. Reverting now until those can be resolved.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107715
base-commit: b5bf9da14d28952b2b88a4c51d556014e2d69397
