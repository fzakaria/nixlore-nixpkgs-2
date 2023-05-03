From: "shlok" <shlok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.streamly-lmdb: unbreak
Date: Wed, 03 May 2023 06:43:45 +0000
Message-ID: <229606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229606
X-GitHub-Login: shlok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- [x] Manually modified `configuration-nix.nix`, `configuration-common.nix`, and `broken.yaml`.
- [x] Tested compilation of all pkgs that depend on this change using `nix-build --no-out-link -A haskellPackages.streamly-lmdb --arg config '{ allowBroken = true; }'`
- [x] Ran `maintainers/scripts/haskell/regenerate-hackage-packages.sh` and included the result in the PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229606
base-commit: b4d9470e68174919f7e03f44eb1434d316da429f
