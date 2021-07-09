From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breezy: 3.2.0 -> 3.2.1
Date: Fri, 09 Jul 2021 20:28:11 +0000
Message-ID: <129767.c877439066@nixpkgs.nixlore.dev>
In-Reply-To: <129767@nixpkgs.nixlore.dev>
References: <129767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129767#issuecomment-877439066
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129767` at dbc34159 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- devpi-client <https://gist.github.com/22d8336de25db30e96a89153c21863e2>

  13 packages built successfully:

- breezy (python38Packages.breezy)
- cabal2nix
- dep2nix
- flatpak-builder
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python38Packages.check-manifest
- python39Packages.breezy
- python39Packages.check-manifest
- vcstool

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/breezy/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129767` at dbc34159 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- devpi-client <https://gist.github.com/6227925dd699264324b32a5751489397>

  13 packages built successfully:

- breezy (python38Packages.breezy)
- cabal2nix
- dep2nix
- flatpak-builder
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python38Packages.check-manifest
- python39Packages.breezy
- python39Packages.check-manifest
- vcstool

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/breezy/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
