From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] spidermonkey_78: fix build on armv7l
Date: Wed, 25 Aug 2021 14:39:59 +0000
Message-ID: <135655.c905560326@nixpkgs.nixlore.dev>
In-Reply-To: <135655@nixpkgs.nixlore.dev>
References: <135655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135655#issuecomment-905560326
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135655` at 9b1ef47a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  29 packages marked as broken and skipped:

- airtame
- cassandra_2_1
- cassandra_2_2
- dockbarx
- electron_3
- electron_4
- electron_5
- globalplatform
- gnash
- gnuradio3_7Packages.gsm
- googleearth-pro
- gppcscconnectionplugin
- gpshell
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- jboss
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- obinskit
- odpdown
- opentsdb
- pig
- spark
- staruml
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin

  2132 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- R
- Sylk
- abcl
- acsccid
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aeon
- aerc
- ...

  31 packages built successfully:

- accountsservice
- clightd
- colord
- gcr (gnome.gcr)
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome2.GConf
- gnome2.gnome_vfs
- gvfs (gnome2.gvfs)
- gnupg (gnupg22)
- gpgme
- jsawk
- libblockdev
- libnma
- libproxy
- libsForQt5.polkit-qt (libsForQt515.polkit-qt ,plasma5Packages.polkit-qt)
- libsForQt512.polkit-qt
- libsForQt514.polkit-qt
- modemmanager
- networkmanager
- pcsclite
- plowshare
- polkit
- python38Packages.xapp
- python39Packages.xapp
- spidermonkey_78
- sysprof
- udisks (udisks2)
- volume_key

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/interpreters/spidermonkey/78.nix:121:5:
```
    |
121 |     license = licenses.gpl2; # TODO: MPL/GPL/LGPL tri-license.
    |     ^
```
