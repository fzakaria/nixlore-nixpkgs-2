From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbus-python: cap MACOSX_DEPLOYMENT_TARGET at 10.16
Date: Wed, 19 May 2021 22:29:49 +0000
Message-ID: <123728.c844540214@nixpkgs.nixlore.dev>
In-Reply-To: <123728@nixpkgs.nixlore.dev>
References: <123728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123728#issuecomment-844540214
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123728` at b3bd4dc7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  105 packages marked as broken and skipped:

- bonfire
- displaycal
- dockbarx
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnokii
- gnome.gnome-documents
- gnuradio3_7
- ...

  976 packages skipped due to time constraints:

- a2jmidid
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aj-snapshot
- almanah
- anki
- ankisyncd
- anydesk
- apache-airflow
- apostrophe
- ...

  28 packages built successfully:

- bluez (bluez5)
- bt-fw-converter
- cdemu-client
- linuxPackages.xpadneo (linuxPackages_5_10.xpadneo)
- linuxPackages_hardened.xpadneo
- linuxPackages_testing_bcachefs.xpadneo
- obex_data_server
- obexfs
- obexftp
- openobex
- python38Packages.bleak
- python38Packages.dbus-next
- python38Packages.dbus-python
- python38Packages.desktop-notifier
- python38Packages.ds4drv
- python38Packages.notify2
- python38Packages.pybluez
- python39Packages.bleak
- python39Packages.dbus-next
- python39Packages.dbus-python
- python39Packages.desktop-notifier
- python39Packages.ds4drv
- python39Packages.notify2
- python39Packages.pybluez
- systemd-wait
- throttled
- ubertooth
- wiiuse

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dbus/default.nix:35:3:
```
   |
35 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dbus/default.nix:36:0:
```
   |
36 |     description = "Python DBus bindings";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/dbus/default.nix:17:5:
```
   |
17 |     ./fix-includedir.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 123728` at b3bd4dc7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  32 packages marked as broken and skipped:

- asymptote
- bonfire
- devede
- displaycal
- dockbarx
- giada
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- ...

  324 packages skipped due to time constraints:

- aj-snapshot
- anki
- ankisyncd
- apache-airflow
- appgate-sdp
- appleseed
- audiality2
- aws-google-auth
- backintime (backintime-qt)
- bolt
- ...

  75 packages built successfully:

- a2jmidid
- autokey
- backintime-common
- blueberry
- caffeine-ng
- cdemu-client
- connman-notify
- orca (gnome.orca)
- guake
- hamster
- i3pystatus
- ibus-engines.table
- jira-cli
- kazam
- maestral (python38Packages.maestral)
- mailnag
- mopidy-iris
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-musicbox-webclient
- mopidy-podcast
- mopidy-scrobbler
- mopidy-somafm
- mopidy-soundcloud
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- ntfy
- numberstation
- openrazer-daemon (python38Packages.openrazer-daemon)
- pass-secret-service
- python38Packages.bleak
- python38Packages.browser-cookie3
- python38Packages.bugwarrior
- python38Packages.dbus-next
- python38Packages.dbus-python
- python38Packages.desktop-notifier
- python38Packages.gtts
- python38Packages.keyring
- python38Packages.launchpadlib
- python38Packages.mwdblib
- python38Packages.notify2
- python38Packages.ofxclient
- python38Packages.openrazer
- python38Packages.poetry
- python38Packages.py3status
- python38Packages.pyicloud
- python38Packages.swspotify
- python38Packages.twine
- python39Packages.bleak
- python39Packages.browser-cookie3
- python39Packages.bugwarrior
- python39Packages.dbus-next
- python39Packages.dbus-python
- python39Packages.desktop-notifier
- python39Packages.keyring
- python39Packages.launchpadlib
- python39Packages.maestral
- python39Packages.mwdblib
- python39Packages.notify2
- python39Packages.ofxclient
- python39Packages.openrazer
- python39Packages.openrazer-daemon
- python39Packages.poetry
- python39Packages.py3status
- python39Packages.pyicloud
- python39Packages.swspotify
- safeeyes
- snapper-gui
- sonata
- spotify-cli-linux
- systemd-wait
- urlwatch
- xfce.catfish

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/dbus/default.nix:17:5:
```
   |
17 |     ./fix-includedir.patch
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dbus/default.nix:36:0:
```
   |
36 |     description = "Python DBus bindings";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dbus/default.nix:35:3:
```
   |
35 |   meta = {
   |   ^
```
