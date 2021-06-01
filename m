From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] usbutils: 012 -> 013
Date: Tue, 01 Jun 2021 18:14:49 +0000
Message-ID: <125254.c852342410@nixpkgs.nixlore.dev>
In-Reply-To: <125254@nixpkgs.nixlore.dev>
References: <125254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125254#issuecomment-852342410
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125254` at cc8409db run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5

  1 package failed to build:

- libsForQt514.discover <https://gist.github.com/09835b158f8182d9fd94a71fc7a96e0d>

  2 packages skipped due to time constraints:

- libsForQt512.discover
- libsForQt512.plasma-thunderbolt

  19 packages built successfully:

- aircrack-ng
- bolt
- fusionInventory
- fwupd
- gnome-firmware-updater
- gnome.gnome-boxes
- hplip
- hplipWithPlugin
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.plasma-thunderbolt (libsForQt515.plasma-thunderbolt ,plasma5Packages.plasma-thunderbolt)
- libsForQt514.plasma-thunderbolt
- remmina
- spice-gtk
- umockdev
- usbutils
- virt-manager
- virt-manager-qt
- virt-viewer
- wifite2

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125254` at cc8409db run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5

  1 package failed to build:

- libsForQt514.discover <https://gist.github.com/70c474c6412807826c311fa27a696ac6>

  12 packages skipped due to time constraints:

- bottles
- kodiPackages.steam-launcher
- libsForQt512.discover
- libsForQt512.plasma-thunderbolt
- lutris
- playonlinux
- protontricks
- steam
- steam-run
- steam-run-native
- ...

  20 packages built successfully:

- aircrack-ng
- bolt
- fusionInventory
- fwupd
- gnome-firmware-updater
- gnome.gnome-boxes
- gnome.gnome-software
- hplip
- hplipWithPlugin
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.plasma-thunderbolt (libsForQt515.plasma-thunderbolt ,plasma5Packages.plasma-thunderbolt)
- libsForQt514.plasma-thunderbolt
- remmina
- spice-gtk
- umockdev
- usbutils
- virt-manager
- virt-manager-qt
- virt-viewer
- wifite2

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/usbutils/default.nix:12:5:
```
   |
12 |     (substituteAll {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/usbutils/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
