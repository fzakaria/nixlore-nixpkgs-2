From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] libexif: 0.6.22 -> 0.6.23
Date: Mon, 13 Sep 2021 00:37:42 +0000
Message-ID: <137574.c917746984@nixpkgs.nixlore.dev>
In-Reply-To: <137574@nixpkgs.nixlore.dev>
References: <137574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137574#issuecomment-917746984
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137574` at f569e485 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- bless
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- odpdown
- photoflow
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.pythonnet
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.pythonnet
- qlandkartegt
- spring
- springLobby

  304 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- avrdudess
- betterlockscreen
- bibata-cursors
- bibata-cursors-translucent
- ...

  13 packages built successfully:

- deco
- epeg
- exif
- feh
- gphoto2
- gphoto2fs
- libexif
- libgdiplus
- libgphoto2
- python38Packages.gphoto2
- python39Packages.gphoto2
- sane-backends
- sxiv

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libexif/default.nix:19:5:
```
   |
19 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 137574` at f569e485 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- odpdown
- scallion

  445 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- appindicator-sharp
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- avrdudess
- bibata-cursors
- bibata-cursors-translucent
- ...

  31 packages built successfully:

- betterlockscreen
- colord
- colord-gtk
- deco
- dotnetPackages.Nuget
- dotnetbuildhelpers
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- fbida
- feh
- fontpreview
- gfbgraph (gnome.gfbgraph)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- libgdata (gnome.libgdata)
- libzapojit (gnome.libzapojit)
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- gphoto2fs
- libexif
- libgdiplus
- libgphoto2
- mono (mono6)
- multilockscreen
- python38Packages.gphoto2
- pywal (python38Packages.pywal)
- python39Packages.pywal
- qiv
- sane-backends
- sxiv
- vivaldi
- xzgv

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libexif/default.nix:19:5:
```
   |
19 |     license = licenses.lgpl21;
   |     ^
```
