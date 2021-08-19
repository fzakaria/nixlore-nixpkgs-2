From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 5.4 -> 5.13
Date: Thu, 19 Aug 2021 16:53:15 +0000
Message-ID: <134733.c902079056@nixpkgs.nixlore.dev>
In-Reply-To: <134733@nixpkgs.nixlore.dev>
References: <134733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134733#issuecomment-902079056
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134733` at 8f506f4d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- googleearth-pro
- grass

  668 packages skipped due to time constraints:

- EBTKS
- adapta-gtk-theme
- alfis
- almanah
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apostrophe
- appgate-sdp
- arc-theme
- areca
- arx-libertatis
- ...

  13 packages built successfully:

- aircrack-ng
- ethtool
- i3status-rust
- k3s
- mpi (openmpi)
- mvapich
- networkmanager
- opensm
- rdma-core
- slurm
- tlp
- ucx
- wifite2

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/ethtool/default.nix:18:5:
```
   |
18 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 134733` at 8f506f4d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages marked as broken and skipped:

- grass
- mvapich
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.pygmt
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.datashader
- python39Packages.fipy
- python39Packages.pygmt
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.tensorflowWithCuda
- qlandkartegt
- spring
- springLobby

  504 packages skipped due to time constraints:

- EBTKS
- adapta-gtk-theme
- aircrack-ng
- alfis
- almanah
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apostrophe
- arc-theme
- arx-libertatis
- asciidoc-full
- ...

  41 packages built successfully:

- appgate-sdp
- blueman
- coretoppings
- ethtool
- flatpak
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter334 (pantheon.mutter)
- k3s
- libnma
- libproxy
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- mpi (openmpi)
- networkmanager
- networkmanager_dmenu
- ostree
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.wingpanel
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- rdma-core
- redshift
- rofi-vpn
- sublime-music
- tlp
- ucx
