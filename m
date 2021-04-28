From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-glib: 0.110 -> 0.112
Date: Wed, 28 Apr 2021 07:41:01 +0000
Message-ID: <120982.c828226510@nixpkgs.nixlore.dev>
In-Reply-To: <120982@nixpkgs.nixlore.dev>
References: <120982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120982#issuecomment-828226510
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120982` at 62241854 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  235 packages marked as broken and skipped:

- aldor
- atom-beta
- bonfire
- cassandra_2_1
- cassandra_2_2
- displaycal
- dockbarx
- electron_3
- electron_4
- electron_5
- ...

  1987 packages skipped due to time constraints:

- DisnixWebService
- R
- Sylk
- _1password-gui
- a2jmidid
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- agi
- aiodnsbrute
- ...

  56 packages built successfully:

- alfred
- authy
- azuredatastudio
- bluez (bluez5)
- cdemu-client
- chromedriver
- connman-notify
- dbus-glib
- dee
- electron (electron_12)
- electron_10
- electron_11
- electron_6
- electron_7
- electron_8
- electron_9
- encryptr
- gnome2.GConf
- gnome2.gnome_vfs
- gnome2.libbonoboui
- gnome2.libgnome
- gnome2.libgnomeui
- gpsd
- gromit-mpx
- hubstaff
- jdk (jdk16 ,jre ,openjdk ,openjdk16)
- libappindicator (libappindicator-gtk3)
- libappindicator-gtk2
- libaudclient
- libdbusmenu
- libdbusmenu-gtk2
- libdbusmenu-gtk3
- libunique
- lightlocker
- lighttable
- marp
- mattermost-desktop
- networkmanager
- networkmanager098
- obex_data_server
- openobex
- openrazer-daemon (python38Packages.openrazer-daemon)
- python38Packages.dbus-next
- python38Packages.dbus-python
- python38Packages.desktop-notifier
- python38Packages.keyring
- python38Packages.notify2
- python38Packages.openrazer
- python38Packages.poetry
- python38Packages.pybluez
- python38Packages.swspotify
- sweep-visualizer
- systemd-wait
- throttled
- tixati
- vscode

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/dbus-glib/default.nix:34:5:
```
   |
34 |     maintainers = [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/dbus-glib/default.nix:32:5:
```
   |
32 |     license = with lib.licenses; [ afl21 gpl2 ];
   |     ^
```
