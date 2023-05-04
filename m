From: "shlok" <shlok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.streamly-archive: improve unbreak
Date: Thu, 04 May 2023 07:08:39 +0000
Message-ID: <229832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229832
X-GitHub-Login: shlok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- [x] Manually modified `configuration-nix.nix` and `configuration-common.nix`, to reflect a more correct setup suggested in this comment by @maralorn: https://github.com/NixOS/nixpkgs/pull/229606#issuecomment-1532886736
- [x] Tested compilation of all pkgs that depend on this change using `nix-build --no-out-link -A haskellPackages.streamly-archive --arg config '{ allowBroken = true; }'`.
- [x] Ran `maintainers/scripts/haskell/regenerate-hackage-packages.sh`, which had no effect (as expected).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229832
base-commit: 2c7ba264d678267669c869402f97958dc1594833
