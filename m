From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskellPackages: use hnix-store 0.5 for hnix, update maintained packages
Date: Fri, 17 Jun 2022 06:44:35 +0000
Message-ID: <177980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177980
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should help with broken `hnix` as it is not yet adapted to most recent `hnix-store` (and we still use older `hnix`).

Marking as draft since I'm not able to run `hackage2nix` and test it.

```
$ ./maintainers/scripts/haskell/regenerate-hackage-packages.sh
Starting hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix ...
error: path '/nix/store/32d1h0bp55v57fwmydgvn5aszh9sa81v-source.drv' is not valid
(use '--show-trace' to show detailed location information)
hackage2nix: user error (Error in $: not enough input)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177980
base-commit: f905e3999bb66121fadef4d09613a799f7468465
