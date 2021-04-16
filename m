From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: fix TLS errors
Date: Fri, 16 Apr 2021 23:25:58 +0000
Message-ID: <119661.c821721227@nixpkgs.nixlore.dev>
In-Reply-To: <119661@nixpkgs.nixlore.dev>
References: <119661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119661#issuecomment-821721227
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119661` at a350ad30 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  1 package failed to build:

- pantheon.appcenter <https://gist.github.com/b2073df5572fecde7e754f0e7f464ec1>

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

--------

Result of `nixpkgs-review pr 119661` at a350ad30 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  1 package failed to build:

- pantheon.appcenter <https://gist.github.com/364e63416d4fabc2b4dbaccc550b1c82>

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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
