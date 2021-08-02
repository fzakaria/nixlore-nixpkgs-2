From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: add wrapPythonPrograms
Date: Mon, 02 Aug 2021 01:57:54 +0000
Message-ID: <132373.c890653411@nixpkgs.nixlore.dev>
In-Reply-To: <132373@nixpkgs.nixlore.dev>
References: <132373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132373#issuecomment-890653411
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132373` at f49c3bb7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libvirt_5_9_0

  191 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.everyone-wrapped
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- ...

  32 packages built successfully:

- ffmpeg-full (arcan.ffmpeg)
- easysnap
- enum4linux
- enum4linux-ng
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.cheese
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgdata (gnome.libgdata)
- gnome.nautilus
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- imagination
- libvirt
- php74Extensions.smbclient
- php80Extensions.smbclient
- python38Packages.pyglet
- python38Packages.pysmbc
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pysmbc
- rabbitvcs
- restream
- samba (samba4)
- sanoid
- smbnetfs
- zfs (zfsStable ,zfsUnstable)
- zfstools

  7 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/samba/4.x.nix:60:5:
```
   |
60 |     ./patch-source3__libads__kerberos_keytab.c.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/samba/4.x.nix:186:5:
```
    |
186 |     license = licenses.gpl3;
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/samba/4.x.nix:59:5:
```
   |
59 |     ./4.x-no-persistent-install.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/samba/4.x.nix:63:5:
```
   |
63 |     ./build-find-pre-built-heimdal-build-tools-in-case-of-.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/samba/4.x.nix:61:5:
```
   |
61 |     ./4.x-no-persistent-install-dynconfig.patch
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

python3.pkgs.wrapPython is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/samba/4.x.nix:85:3:
```
   |
85 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/samba/4.x.nix:62:5:
```
   |
62 |     ./4.x-fix-makeflags-parsing.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 132373` at f49c3bb7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- libvirt_5_9_0
- libvmi
- obs-studio-plugins.obs-ndi

  148 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- arcan.arcan
- ffmpeg-full (arcan.ffmpeg)
- arcan.xarcan
- autofs5
- bareos
- calls
- ceph (ceph-dev)
- ...

  34 packages built successfully:

- bubblemail
- chrome-gnome-shell
- docker-machine-kvm2
- enum4linux
- enum4linux-ng
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- folks (gnome.folks)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgdata (gnome.libgdata)
- libzapojit (gnome.libzapojit)
- gnome.nautilus
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- libvirt
- minikube
- pantheon.elementary-session-settings
- pantheon.wingpanel-indicator-datetime
- perl534Packages.SysVirt
- python38Packages.pysmbc
- python39Packages.libvirt
- python39Packages.pysmbc
- rabbitvcs
- samba (samba4)
- sambaFull (samba4Full)
- sanoid
- zfs (zfsStable ,zfsUnstable)
- zfstools
