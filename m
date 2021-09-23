From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.wadllib: 1.3.5 -> 1.3.6
Date: Thu, 23 Sep 2021 05:39:38 +0000
Message-ID: <139091.c925519484@nixpkgs.nixlore.dev>
In-Reply-To: <139091@nixpkgs.nixlore.dev>
References: <139091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139091#issuecomment-925519484
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139091` at 1dbe047a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- devpi-client <https://gist.github.com/7ec46684ab83f6ebe2d182ca7a95cfa5>

  19 packages built successfully:

- breezy (python39Packages.breezy)
- cabal2nix
- dep2nix
- flatpak-builder
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python38Packages.breezy
- python38Packages.check-manifest
- python38Packages.launchpadlib
- python38Packages.lazr-restfulclient
- python38Packages.wadllib
- python39Packages.check-manifest
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- python39Packages.wadllib
- vcstool

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/wadllib/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139091` at 1dbe047a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- devpi-client <https://gist.github.com/dc52a66c56408fc9fe2b94fdf5bec5b9>

  19 packages built successfully:

- breezy (python39Packages.breezy)
- cabal2nix
- dep2nix
- flatpak-builder
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python38Packages.breezy
- python38Packages.check-manifest
- python38Packages.launchpadlib
- python38Packages.lazr-restfulclient
- python38Packages.wadllib
- python39Packages.check-manifest
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- python39Packages.wadllib
- vcstool

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/wadllib/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
