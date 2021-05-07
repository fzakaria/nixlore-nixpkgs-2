From: "shlok" <shlok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.streamly-lmdb: unbreak
Date: Fri, 07 May 2021 18:08:18 +0000
Message-ID: <122072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122072
X-GitHub-Login: shlok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The latest version of streamly-lmdb (0.2.1) is not broken at all.

###### Things done

- [x] Tested compilation of all pkgs that depend on this change using `nix-build --no-out-link -A haskellPackages.streamly-lmdb --arg config '{ allowBroken = true; }'`
- [x] Ran `maintainers/scripts/haskell/regenerate-hackage-packages.sh` and included the result in the commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122072
base-commit: eac644213ee96077526860f05e23053968291394
