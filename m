From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.13.7 -> 4.14.4
Date: Thu, 27 May 2021 22:14:12 +0000
Message-ID: <124693.c849976287@nixpkgs.nixlore.dev>
In-Reply-To: <124693@nixpkgs.nixlore.dev>
References: <124693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124693#issuecomment-849976287
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124693` at 2db53555 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sambaFull <https://gist.github.com/b16aa0ed7dae6451c4804e28059c585d> (samba4Full)

  124 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- autofs5
- calls
- clementine
- clementineUnfree
- dropbox-cli
- elementary-planner
- empathy (gnome.empathy)
- evolution-ews
- ...

  49 packages built successfully:

- almanah
- bubblemail
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- enum4linux
- enum4linux-ng
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- folks (gnome.folks)
- gfbgraph (gnome.gfbgraph)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-online-miners
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgdata (gnome.libgdata)
- libzapojit (gnome.libzapojit)
- gnome.nautilus
- gnome.nautilus-python
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- kgx
- libsForQt5.kdenetwork-filesharing (libsForQt515.kdenetwork-filesharing ,plasma5Packages.kdenetwork-filesharing)
- libsForQt514.kdenetwork-filesharing
- mailnagWithPlugins
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- php73Extensions.smbclient
- php74Extensions.smbclient
- php80Extensions.smbclient
- python38Packages.pysmbc
- python39Packages.pysmbc
- rabbitvcs
- samba (samba4)
- smbnetfs

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/samba/4.x.nix:60:5:
```
   |
60 |     ./4.x-fix-makeflags-parsing.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/samba/4.x.nix:58:5:
```
   |
58 |     ./patch-source3__libads__kerberos_keytab.c.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/samba/4.x.nix:59:5:
```
   |
59 |     ./4.x-no-persistent-install-dynconfig.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/samba/4.x.nix:57:5:
```
   |
57 |     ./4.x-no-persistent-install.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/samba/4.x.nix:157:5:
```
    |
157 |     license = licenses.gpl3;
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124693` at 2db53555 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-ndi

  1 package failed to build:

- sambaFull <https://gist.github.com/7fa469a6bde2d6faa5ef2325328885ef> (samba4Full)

  94 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- autofs5
- calls
- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- clementine
- empathy (gnome.empathy)
- evolution-ews
- far2l
- ...

  46 packages built successfully:

- almanah
- bubblemail
- chrome-gnome-shell
- cinnamon.cinnamon-control-center
- enum4linux
- enum4linux-ng
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- folks (gnome.folks)
- gfbgraph (gnome.gfbgraph)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-initial-setup
- gnome.gnome-maps
- gnome.gnome-online-miners
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgdata (gnome.libgdata)
- libzapojit (gnome.libzapojit)
- gnome.nautilus
- gnome.nautilus-python
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- kgx
- libsForQt5.kdenetwork-filesharing (libsForQt515.kdenetwork-filesharing ,plasma5Packages.kdenetwork-filesharing)
- libsForQt514.kdenetwork-filesharing
- mailnagWithPlugins
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- python38Packages.pysmbc
- python39Packages.pysmbc
- rabbitvcs
- samba (samba4)
- smbnetfs
- system-config-printer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
