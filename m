From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: add gawk to buildInputs
Date: Sat, 24 Jul 2021 01:31:15 +0000
Message-ID: <131147.c885982307@nixpkgs.nixlore.dev>
In-Reply-To: <131147@nixpkgs.nixlore.dev>
References: <131147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131147#issuecomment-885982307
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131147` at de3a208b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- hplipWithPlugin_3_16_11
- hplip_3_16_11
- odpdown

  1 package failed to build:

- libsForQt514.discover <https://gist.github.com/162e4ce998ba2f3f9955d641e934596e>

  36 packages skipped due to time constraints:

- adapta-gtk-theme
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-screensaver
- darktable
- digikam
- eolie
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-session (gnome.gnome_session)
- ...

  59 packages built successfully:

- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- colord
- colord-gtk
- epkowa
- fbida
- fgallery
- fwupd
- gImageReader
- geeqie
- gnome-firmware-updater
- gnome.gnome-color-manager
- gnome.gnome-disk-utility
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gpaste
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- simple-scan (gnome.simple-scan)
- haskellPackages.bindings-sane
- hplip
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.libksane (libsForQt515.libksane ,plasma5Packages.libksane)
- libsForQt514.libksane
- monitor
- ocrfeeder
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.switchboard-plug-mouse-touchpad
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
- paperwork
- perl532Packages.ImageSane
- perl534Packages.ImageSane
- phoc
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.sane
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.sane
- sane-airscan
- sane-backends
- sane-frontends
- scanbd
- skanlite
- weston
- westonLite
- xdg-desktop-portal-gtk
- xiccd

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131147` at de3a208b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- hplipWithPlugin_3_16_11
- hplip_3_16_11
- odpdown

  1 package failed to build:

- libsForQt514.discover <https://gist.github.com/a9681dd6c539d49d00eceabca9c60040>

  59 packages skipped due to time constraints:

- adapta-gtk-theme
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- darktable
- digikam
- eolie
- gnome.gnome-control-center (gnome.gnome_control_center)
- ...

  62 packages built successfully:

- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- colord
- colord-gtk
- diffoscope
- epkowa
- fbida
- fgallery
- fwupd
- gImageReader
- geeqie
- gnome-firmware-updater
- gnome.gnome-color-manager
- gnome.gnome-disk-utility
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gpaste
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- simple-scan (gnome.simple-scan)
- haskellPackages.bindings-sane
- hplip
- libinsane
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.libksane (libsForQt515.libksane ,plasma5Packages.libksane)
- libsForQt514.libksane
- masterpdfeditor
- masterpdfeditor4
- monitor
- ocrfeeder
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.switchboard-plug-mouse-touchpad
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
- paperwork
- perl532Packages.ImageSane
- perl534Packages.ImageSane
- phoc
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.sane
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.sane
- sane-airscan
- sane-backends
- sane-frontends
- scanbd
- skanlite
- weston
- westonLite
- xiccd

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-ljpeg' doesn't match anything in file '/nix/store/8y4j9nqpmkky3mvhc0sf4581gj86c7hh-sane-backends-1.0.32/lib/libsane.la'
Near pkgs/applications/graphics/sane/backends/default.nix:95:0:
```
   |
95 |     description = "SANE (Scanner Access Now Easy) backends";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
