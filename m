From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.lazr-uri: 1.0.5 -> 1.0.6
Date: Tue, 14 Sep 2021 10:09:46 +0000
Message-ID: <137783.c919010063@nixpkgs.nixlore.dev>
In-Reply-To: <137783@nixpkgs.nixlore.dev>
References: <137783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137783#issuecomment-919010063
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137783` at 19310411 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built successfully:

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
- python38Packages.lazr-uri
- python38Packages.wadllib
- python39Packages.check-manifest
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- python39Packages.lazr-uri
- python39Packages.wadllib
- vcstool

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/lazr-uri/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 137783` at 19310411 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built successfully:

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
- python38Packages.lazr-uri
- python38Packages.wadllib
- python39Packages.check-manifest
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- python39Packages.lazr-uri
- python39Packages.wadllib
- vcstool

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/lazr-uri/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl3;
   |     ^
```
