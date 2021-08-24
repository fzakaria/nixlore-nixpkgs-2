From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dulwich: 0.20.24 -> 0.20.25
Date: Tue, 24 Aug 2021 08:41:10 +0000
Message-ID: <135514.c904444859@nixpkgs.nixlore.dev>
In-Reply-To: <135514@nixpkgs.nixlore.dev>
References: <135514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135514#issuecomment-904444859
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135514` at 216ade27 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- devpi-client <https://gist.github.com/dbcd3f12efeddd97cba5e13775e1e6b1>
- xandikos <https://gist.github.com/ea538facb89a747663af2ff90dfde66c>

  20 packages built successfully:

- breezy (python39Packages.breezy)
- cabal2nix
- dep2nix
- errbot
- flatpak-builder
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- klaus (python39Packages.klaus)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python38Packages.breezy
- python38Packages.check-manifest
- python38Packages.dulwich
- python38Packages.klaus
- python39Packages.check-manifest
- python39Packages.dulwich
- rabbitvcs
- reno
- vcstool

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135514` at 216ade27 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- devpi-client <https://gist.github.com/aba4597299c2c26c1a76cce0bc83cd92>
- xandikos <https://gist.github.com/acd9297c913e8069cfe91b1882b78f8a>

  20 packages built successfully:

- breezy (python39Packages.breezy)
- cabal2nix
- dep2nix
- errbot
- flatpak-builder
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- klaus (python39Packages.klaus)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python38Packages.breezy
- python38Packages.check-manifest
- python38Packages.dulwich
- python38Packages.klaus
- python39Packages.check-manifest
- python39Packages.dulwich
- rabbitvcs
- reno
- vcstool

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
