From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: add disconnects hotfix
Date: Fri, 26 Mar 2021 11:41:16 +0000
Message-ID: <117680.c808150223@nixpkgs.nixlore.dev>
In-Reply-To: <117680@nixpkgs.nixlore.dev>
References: <117680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117680#issuecomment-808150223
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117680` at 07d38576 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  141 packages marked as broken and skipped:

- gnokii
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- gtkd
- libsForQt512.akonadi-calendar
- libsForQt512.akonadiconsole
- libsForQt512.alkimia
- libsForQt512.baloo-widgets
- libsForQt512.bomber
- ...

  656 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- almanah
- apostrophe
- appgate-sdp
- aravis
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- ...

  14 packages built successfully:

- bluetooth_battery
- bluez (bluez5)
- bt-fw-converter
- cwiid
- obexfs
- obexftp
- openobex
- python38Packages.bleak
- python38Packages.bt_proximity
- python38Packages.pybluez
- python39Packages.bt_proximity
- python39Packages.ds4drv
- python39Packages.pybluez
- wiiuse

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/bluez/default.nix:119:3:
```
    |
119 |   meta = with lib; {
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/bluez/default.nix:48:5:
```
   |
48 |     ./28ddec8d6.patch #disconnect fix
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/bluez/default.nix:122:5:
```
    |
122 |     license = with licenses; [ gpl2 lgpl21 ];
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/bluez/default.nix:122:5:
```
    |
122 |     license = with licenses; [ gpl2 lgpl21 ];
    |     ^
```
