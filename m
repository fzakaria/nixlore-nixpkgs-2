From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.lazr-restfulclient: 0.14.3 -> 0.14.4
Date: Tue, 14 Sep 2021 07:29:43 +0000
Message-ID: <137758.c918887077@nixpkgs.nixlore.dev>
In-Reply-To: <137758@nixpkgs.nixlore.dev>
References: <137758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137758#issuecomment-918887077
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137758` at 77c881aa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages built successfully:

- breezy (python39Packages.breezy)
- cabal2nix
- dep2nix
- devpi-client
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
- python39Packages.check-manifest
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- vcstool

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/lazr-restfulclient/default.nix:39:5:
```
   |
39 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 137758` at 77c881aa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages built successfully:

- breezy (python39Packages.breezy)
- cabal2nix
- dep2nix
- devpi-client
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
- python39Packages.check-manifest
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- vcstool

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/lazr-restfulclient/default.nix:39:5:
```
   |
39 |     license = licenses.lgpl3;
   |     ^
```
