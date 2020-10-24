From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.trifecta: dontCheck on darwin
Date: Sat, 24 Oct 2020 21:58:55 +0000
Message-ID: <101602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101602
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/129070963/nixlog/1

This unblocks `nixpkgs-unstable` while we're trying to get the `cctools` problems resolved.

https://github.com/NixOS/nixpkgs/pull/101442
https://github.com/NixOS/nixpkgs/pull/101441
https://github.com/NixOS/nixpkgs/issues/101330

Built shellcheck (and pandoc) on darwin.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101602
base-commit: a020c1b5910fbcb7fa0c0f3084cf3784ab5c7a53
