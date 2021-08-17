From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2021.1 -> 2021.3
Date: Tue, 17 Aug 2021 14:01:34 +0000
Message-ID: <134258.c900324997@nixpkgs.nixlore.dev>
In-Reply-To: <134258@nixpkgs.nixlore.dev>
References: <134258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134258#issuecomment-900324997
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134258` at 73955fb6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- libsForQt512.discover
- libsForQt514.discover

  15 packages built successfully:

- flatpak
- flatpak-builder
- gnome-builder
- gnome.gnome-software
- haskellPackages.gi-ostree
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- malcontent-ui
- minishift
- ostree
- pantheon.appcenter
- pantheon.sideload
- rpm-ostree
- vala-language-server
- xdg-desktop-portal
- xdg-desktop-portal-gtk

--------

Result of `nixpkgs-review pr 134258` at 73955fb6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- libsForQt512.discover
- libsForQt514.discover

  15 packages built successfully:

- flatpak
- flatpak-builder
- gnome-builder
- gnome.gnome-software
- haskellPackages.gi-ostree
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- malcontent-ui
- minishift
- ostree
- pantheon.appcenter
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
