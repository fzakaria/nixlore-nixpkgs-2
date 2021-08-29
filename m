From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orc: disable failing test suite on armv7l
Date: Sun, 29 Aug 2021 07:33:02 +0000
Message-ID: <136081.c907745052@nixpkgs.nixlore.dev>
In-Reply-To: <136081@nixpkgs.nixlore.dev>
References: <136081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136081#issuecomment-907745052
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136081` at 88d416b3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- curaByDagoma
- cura_stable
- displaycal
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- googleearth-pro
- grass
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- loxodo
- metamorphose2
- odpdown
- plover.stable
- scyther
- termplay
- torchat
- vdrPlugins.xineliboutput
- winpdb

  1 package failed to build:

- googleearth <https://gist.github.com/3b4a95ca916e32c15f877b5ea01fe815>

  1333 packages skipped due to time constraints:

- MIDIVisualizer
- Sylk
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aegisub
- ahoviewer
- alarm-clock-applet
- alfis
- almanah
- alpine-make-vm-image
- ...

  30 packages built successfully:

- clutter (gnome.clutter)
- clutter-gtk (gnome.clutter-gtk)
- cogl (gnome.cogl)
- dleyna-server
- gnome.gnome-bluetooth
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gsound (gnome.gsound)
- libcanberra-gtk2 (gnome2.libcanberra-gtk2)
- gst_all_1.gst-libav
- gst_all_1.gst-plugins-base
- gst_all_1.gst-plugins-good
- gst_all_1.gst-plugins-ugly
- gupnp-dlna
- hpmyroom
- kodelife
- libcamera
- libcanberra (libcanberra_kde)
- libcanberra-gtk3
- libnice
- qt5.qtmultimedia (libsForQt5.qtmultimedia ,qt515.qtmultimedia)
- nice-dcv-client
- orc
- pipewire
- pipewire_0_2
- python38Packages.gst-python
- python39Packages.gst-python
- schroedinger
- spice
- viber

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/orc/default.nix:42:5:
```
   |
42 |     maintainers = [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136081` at 88d416b3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  36 packages marked as broken and skipped:

- bless
- cura_stable
- displaycal
- easyeffects
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- grass
- gtkd
- loxodo
- metamorphose2
- obs-studio-plugins.obs-ndi
- odpdown
- photoflow
- plover.stable
- poedit
- pulseeffects-legacy
- python38Packages.foxdot
- python39Packages.foxdot
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- siril
- sonic-pi
- springLobby
- termplay
- tilix
- torchat
- winpdb

  1073 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- ahoviewer
- alarm-clock-applet
- alfis
- almanah
- alpine-make-vm-image
- anki
- ankisyncd
- ...

  45 packages built successfully:

- clutter (gnome.clutter)
- clutter-gst (gnome.clutter-gst)
- clutter-gtk (gnome.clutter-gtk)
- cogl (gnome.cogl)
- cozy
- crowbar
- dleyna-server
- freerdp (freerdpUnstable)
- gnome.gdm
- gnome.gnome-bluetooth
- gnome.gnome-clocks
- gnome.gnome-remote-desktop
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gsound (gnome.gsound)
- libchamplain (gnome.libchamplain)
- libcanberra-gtk2 (gnome2.libcanberra-gtk2)
- gspeech
- gst_all_1.gst-devtools
- gst_all_1.gst-libav
- gst_all_1.gst-plugins-base
- gst_all_1.gst-plugins-good
- gst_all_1.gst-plugins-ugly
- gtk-frdp
- gupnp-dlna
- haskellPackages.gi-gstbase
- kazam
- kodelife
- libcanberra (libcanberra_kde)
- libcanberra-gtk3
- libextractor
- libnice
- qt5.qtmultimedia (libsForQt5.qtmultimedia ,qt515.qtmultimedia)
- qt512.qtmultimedia (libsForQt512.qtmultimedia)
- qt514.qtmultimedia (libsForQt514.qtmultimedia)
- nice-dcv-client
- orc
- pipewire
- pipewire_0_2
- python38Packages.gst-python
- python39Packages.gst-python
- rapid-photo-downloader
- schroedinger
- spice
- spice-gtk
- xneur

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/orc/default.nix:42:5:
```
   |
42 |     maintainers = [ ];
   |     ^
```
