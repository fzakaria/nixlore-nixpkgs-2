From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] samba4: add wrapPythonPrograms
Date: Wed, 04 Aug 2021 15:22:36 +0000
Message-ID: <132658.c892750050@nixpkgs.nixlore.dev>
In-Reply-To: <132658@nixpkgs.nixlore.dev>
References: <132658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132658#issuecomment-892750050
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132658` at 508ebecf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-ndi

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

  47 packages built successfully:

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
- gnome.gnome-contacts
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
- sambaFull (samba4Full)
- smbnetfs
- system-config-printer

--------

Result of `nixpkgs-review pr 132658` at 508ebecf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  124 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- autofs5
- calls
- cinnamon.cinnamon-screensaver
- clementine
- clementineUnfree
- dropbox-cli
- elementary-planner
- empathy (gnome.empathy)
- ...

  50 packages built successfully:

- almanah
- bubblemail
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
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
- sambaFull (samba4Full)
- smbnetfs
- system-config-printer

  6 suggestions:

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
Near pkgs/servers/samba/4.x.nix:60:5:
```
   |
60 |     ./4.x-fix-makeflags-parsing.patch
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
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/samba/4.x.nix:59:5:
```
   |
59 |     ./4.x-no-persistent-install-dynconfig.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/samba/4.x.nix:164:5:
```
    |
164 |     license = licenses.gpl3;
    |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

python3.pkgs.wrapPython is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/samba/4.x.nix:80:3:
```
   |
80 |   buildInputs = [
   |   ^
```
