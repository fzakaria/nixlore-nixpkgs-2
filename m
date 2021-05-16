From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: fix darwin build
Date: Sun, 16 May 2021 21:55:06 +0000
Message-ID: <123286.c841882877@nixpkgs.nixlore.dev>
In-Reply-To: <123286@nixpkgs.nixlore.dev>
References: <123286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123286#issuecomment-841882877
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123286` at b495a043 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  187 packages marked as broken and skipped:

- gnokii
- gnome.gnome-documents
- gtkd
- hunter
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadi-search
- libsForQt512.akonadiconsole
- libsForQt512.akregator
- libsForQt512.alkimia
- ...

  615 packages skipped due to time constraints:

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

  65 packages built successfully:

- bluez (bluez5)
- bt-fw-converter
- cwiid
- farstream
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-clocks
- gnome.gnome-remote-desktop
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter
- networkmanagerapplet (gnome.networkmanagerapplet)
- gst_all_1.gst-plugins-bad
- haskellPackages.hcwiid
- libical
- libnma
- libproxy
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-search (libsForQt515.akonadi-search ,plasma5Packages.akonadi-search)
- libsForQt5.calendarsupport (libsForQt515.calendarsupport ,plasma5Packages.calendarsupport)
- libsForQt5.kcalendarcore (libsForQt515.kcalendarcore ,plasma5Packages.kcalendarcore)
- libsForQt5.kcalutils (libsForQt515.kcalutils ,plasma5Packages.kcalutils)
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.kmailtransport (libsForQt515.kmailtransport ,plasma5Packages.kmailtransport)
- libsForQt5.ktnef (libsForQt515.ktnef ,plasma5Packages.ktnef)
- libsForQt5.libgravatar (libsForQt515.libgravatar ,plasma5Packages.libgravatar)
- libsForQt5.libkdepim (libsForQt515.libkdepim ,plasma5Packages.libkdepim)
- libsForQt5.libkgapi (libsForQt515.libkgapi ,plasma5Packages.libkgapi)
- libsForQt5.mailimporter (libsForQt515.mailimporter ,plasma5Packages.mailimporter)
- libsForQt5.pimcommon (libsForQt515.pimcommon ,plasma5Packages.pimcommon)
- qt5.qtconnectivity (libsForQt5.qtconnectivity ,qt515.qtconnectivity)
- qt512.qtconnectivity (libsForQt512.qtconnectivity)
- libsForQt514.kdelibs4support
- qt514.qtconnectivity (libsForQt514.qtconnectivity)
- linuxPackages.xpadneo (linuxPackages_5_10.xpadneo)
- linuxPackages_4_14.xpadneo
- linuxPackages_4_19.xpadneo
- linuxPackages_5_11.xpadneo (linuxPackages_latest.xpadneo)
- linuxPackages_5_12.xpadneo
- linuxPackages_5_4.xpadneo
- linuxPackages_hardened.xpadneo
- linuxPackages_latest_hardened.xpadneo
- linuxPackages_lqx.xpadneo
- linuxPackages_zen.xpadneo
- networkmanager
- obex_data_server
- obexfs
- obexftp
- openobex
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-power
- phoc
- pipewire
- python38Packages.bleak
- python38Packages.ds4drv
- python38Packages.pybluez
- python39Packages.bleak
- python39Packages.ds4drv
- python39Packages.pybluez
- telepathy-farstream
- ubertooth
- wiiuse

--------

Result of `nixpkgs-review pr 123286` at b495a043 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  184 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnokii
- gnome.gnome-documents
- googleearth-pro
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadi-search
- ...

  733 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- almanah
- anydesk
- apostrophe
- appgate-sdp
- aravis
- arc-theme
- areca
- arx-libertatis
- ...

  72 packages built successfully:

- bluez (bluez5)
- bt-fw-converter
- cwiid
- farstream
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-clocks
- gnome.gnome-remote-desktop
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter
- networkmanagerapplet (gnome.networkmanagerapplet)
- gst_all_1.gst-plugins-bad
- haskellPackages.hcwiid
- libical
- libnma
- libproxy
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-search (libsForQt515.akonadi-search ,plasma5Packages.akonadi-search)
- libsForQt5.kalarmcal (libsForQt515.kalarmcal ,plasma5Packages.kalarmcal)
- libsForQt5.kcalendarcore (libsForQt515.kcalendarcore ,plasma5Packages.kcalendarcore)
- libsForQt5.kcalutils (libsForQt515.kcalutils ,plasma5Packages.kcalutils)
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.kmailtransport (libsForQt515.kmailtransport ,plasma5Packages.kmailtransport)
- libsForQt5.ktnef (libsForQt515.ktnef ,plasma5Packages.ktnef)
- libsForQt5.libgravatar (libsForQt515.libgravatar ,plasma5Packages.libgravatar)
- libsForQt5.libkdepim (libsForQt515.libkdepim ,plasma5Packages.libkdepim)
- libsForQt5.libkgapi (libsForQt515.libkgapi ,plasma5Packages.libkgapi)
- libsForQt5.mailimporter (libsForQt515.mailimporter ,plasma5Packages.mailimporter)
- libsForQt5.pimcommon (libsForQt515.pimcommon ,plasma5Packages.pimcommon)
- qt5.qtconnectivity (libsForQt5.qtconnectivity ,qt515.qtconnectivity)
- qt512.qtconnectivity (libsForQt512.qtconnectivity)
- libsForQt514.kdelibs4support
- qt514.qtconnectivity (libsForQt514.qtconnectivity)
- linuxPackages.xpadneo (linuxPackages_5_10.xpadneo)
- linuxPackages_4_14.xpadneo
- linuxPackages_4_19.xpadneo
- linuxPackages_4_4.xpadneo
- linuxPackages_4_9.xpadneo
- linuxPackages_5_11.xpadneo (linuxPackages_latest.xpadneo)
- linuxPackages_5_12.xpadneo
- linuxPackages_5_4.xpadneo
- linuxPackages_hardened.xpadneo
- linuxPackages_latest_hardened.xpadneo
- linuxPackages_lqx.xpadneo
- linuxPackages_testing_bcachefs.xpadneo
- linuxPackages_xanmod.xpadneo
- linuxPackages_zen.xpadneo
- networkmanager
- obex_data_server
- obexfs
- obexftp
- openobex
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-power
- phoc
- pipewire
- python38Packages.bleak
- python38Packages.ds4drv
- python38Packages.pybluez
- python39Packages.bleak
- python39Packages.ds4drv
- python39Packages.pybluez
- sc-controller
- telepathy-farstream
- ubertooth
- urserver
- wiiuse
- xwiimote

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libical/default.nix:102:3:
```
    |
102 |   meta = with lib; {
    |   ^
```
