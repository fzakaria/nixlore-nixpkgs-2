From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastimport: requires Python >= 3.5
Date: Sat, 03 Jul 2021 16:50:40 +0000
Message-ID: <129131.c873436257@nixpkgs.nixlore.dev>
In-Reply-To: <129131@nixpkgs.nixlore.dev>
References: <129131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129131#issuecomment-873436257
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129131` at 08a338ef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- devpi-client <https://gist.github.com/2f719c80b1d9777ffc980a905dd24263>

  23 packages built successfully:

- breezy (python38Packages.breezy)
- cabal2nix
- dep2nix
- errbot
- flatpak-builder
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- klaus (python38Packages.klaus)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python38Packages.check-manifest
- python38Packages.dulwich
- python38Packages.fastimport
- python39Packages.breezy
- python39Packages.check-manifest
- python39Packages.dulwich
- python39Packages.fastimport
- python39Packages.klaus
- rabbitvcs
- reno
- vcstool
- xandikos

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129131` at 08a338ef run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- devpi-client <https://gist.github.com/fcf9732c961ee564d9e5efbcaeaa613e>

  23 packages built successfully:

- breezy (python38Packages.breezy)
- cabal2nix
- dep2nix
- errbot
- flatpak-builder
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- klaus (python38Packages.klaus)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python38Packages.check-manifest
- python38Packages.dulwich
- python38Packages.fastimport
- python39Packages.breezy
- python39Packages.check-manifest
- python39Packages.dulwich
- python39Packages.fastimport
- python39Packages.klaus
- rabbitvcs
- reno
- vcstool
- xandikos

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
