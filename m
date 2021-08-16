From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve/fix "nix-prefetch-git --fetch-lfs"
Date: Mon, 16 Aug 2021 06:18:40 +0000
Message-ID: <134122.c899253593@nixpkgs.nixlore.dev>
In-Reply-To: <134122@nixpkgs.nixlore.dev>
References: <134122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134122#issuecomment-899253593
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134122` at 7692232a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- bundix
- cabal2nix
- crate2nix
- dep2nix
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update-source
- nvfetcher
- update-nix-fetchgit
- vgo2nix

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:22:5:
```
   |
22 |     meta = with lib; {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:13:5:
```
   |
13 |     installPhase = ''
   |     ^
```
