From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: build with readline80
Date: Fri, 05 Mar 2021 17:37:34 +0000
Message-ID: <115201.c791573177@nixpkgs.nixlore.dev>
In-Reply-To: <115201@nixpkgs.nixlore.dev>
References: <115201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115201#issuecomment-791573177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115201` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

28 packages marked as broken and skipped:

- libsForQt512.kde-cli-tools
- libsForQt512.kdeplasma-addons
- libsForQt512.khotkeys
- libsForQt512.kinfocenter
- libsForQt512.kmenuedit
- libsForQt512.krohnkite
- libsForQt512.kwin-dynamic-workspaces
- libsForQt512.kwin-tiling
- libsForQt512.parachute
- libsForQt512.plasma-desktop
- libsForQt512.plasma-disks
- libsForQt512.plasma-workspace
- libsForQt512.powerdevil
- libsForQt512.systemsettings
- libsForQt514.kde-cli-tools
- libsForQt514.kdeplasma-addons
- libsForQt514.khotkeys
- libsForQt514.kinfocenter
- libsForQt514.kmenuedit
- libsForQt514.krohnkite
- libsForQt514.kwin-dynamic-workspaces
- libsForQt514.kwin-tiling
- libsForQt514.parachute
- libsForQt514.plasma-desktop
- libsForQt514.plasma-disks
- libsForQt514.plasma-workspace
- libsForQt514.powerdevil
- libsForQt514.systemsettings

23 packages built:

- kdev-php
- kdev-python
- kdevelop
- kdevelop-unwrapped
- libqalculate
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kinfocenter (libsForQt515.kinfocenter ,plasma5Packages.kinfocenter)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-desktop (libsForQt515.plasma-desktop ,plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.powerdevil (libsForQt515.powerdevil ,plasma5Packages.powerdevil)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- nasc
- qalculate-gtk
- rofi-calc
- wacomtablet

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

kdev-php:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/kdevelop5/kdev-php.nix:22:5:
```
   |
22 |     license = [ licenses.gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
