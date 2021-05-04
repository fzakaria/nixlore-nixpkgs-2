From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breezy: 3.1.0 -> 3.2.0
Date: Tue, 04 May 2021 10:53:54 +0000
Message-ID: <121671.c831852592@nixpkgs.nixlore.dev>
In-Reply-To: <121671@nixpkgs.nixlore.dev>
References: <121671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121671#issuecomment-831852592
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121671` at 3a3e05b5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- breezy (python38Packages.breezy)
- cabal2nix
- dep2nix
- devpi-client
- flatpak-builder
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
--------

Result of `nixpkgs-review pr 121671` at 3a3e05b5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- breezy (python38Packages.breezy)
- cabal2nix
- dep2nix
- devpi-client
- flatpak-builder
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
