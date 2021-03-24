From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2020.8 -> 2021.1
Date: Wed, 24 Mar 2021 19:32:23 +0000
Message-ID: <117503.c806101165@nixpkgs.nixlore.dev>
In-Reply-To: <117503@nixpkgs.nixlore.dev>
References: <117503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117503#issuecomment-806101165
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117503` at 152b6aee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  3 packages failed to build:

- gnome-builder <https://gist.github.com/ccb3afed45cf50a809e3d19f7db466ba>
- pantheon.appcenter <https://gist.github.com/bb111d725fa0b9a8ffdc132cec182eae>
- vala-language-server <https://gist.github.com/69873bb37ca19fbf545140061d765349>

  12 packages built successfully:

- flatpak
- flatpak-builder
- gnome3.gnome-software
- haskellPackages.gi-ostree
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- malcontent-ui
- minishift
- ostree
- pantheon.sideload
- rpm-ostree
- xdg-desktop-portal
- xdg-desktop-portal-gtk

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/ostree/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117503` at 152b6aee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  1 package failed to build:

- pantheon.appcenter <https://gist.github.com/ae2e7ae758fae763089cfe5f4b19ae0c>

  14 packages built successfully:

- flatpak
- flatpak-builder
- gnome-builder
- gnome3.gnome-software
- haskellPackages.gi-ostree
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- malcontent-ui
- minishift
- ostree
- pantheon.sideload
- rpm-ostree
- vala-language-server
- xdg-desktop-portal
- xdg-desktop-portal-gtk

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/ostree/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
