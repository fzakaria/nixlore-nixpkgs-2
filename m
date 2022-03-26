From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: use fetchpatch's `relative` argument
Date: Sat, 26 Mar 2022 09:04:41 +0000
Message-ID: <165823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165823
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuation of https://github.com/NixOS/nixpkgs/pull/165327

The `hls-test-utils` patch is equivalent after dropping `includes`.

There are no uses of `stripLen` left in `haskell-modules`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165823
base-commit: 372d0a707e13e20443543461ff4f7c00454dea8c
