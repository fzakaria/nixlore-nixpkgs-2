From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: build with nss by default for signature support
Date: Mon, 24 May 2021 21:33:32 +0000
Message-ID: <124294.c847350966@nixpkgs.nixlore.dev>
In-Reply-To: <124294@nixpkgs.nixlore.dev>
References: <124294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124294#issuecomment-847350966
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124294` at 20a40fca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  81 packages marked as broken and skipped:

- gnome.gnome-documents
- grass
- green-pdfviewer
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- libsForQt512.baloo
- libsForQt512.baloo-widgets
- libsForQt512.discover
- ...

  3 packages failed to build:

- mat2 <https://gist.github.com/41bfdcb18e83b410ec1971f40709cb52> (python38Packages.mat2)
- metadata-cleaner <https://gist.github.com/2bf0f12a182433a56f298254e8c763f4>
- python39Packages.mat2 <https://gist.github.com/e6f62ec1af369eaf7a39716ee42221e1>

  213 packages skipped due to time constraints:

- adapta-gtk-theme
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apvlv
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- bibata-cursors
- bibata-cursors-translucent
- bibata-extra-cursors
- ...

  72 packages built successfully:

- aesop
- colord
- colord-gtk
- diff-pdf
- eolie
- epkowa
- fbida
- fgallery
- gnome.file-roller
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-user-share
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- gnome.nautilus
- gnome.nautilus-python
- tracker-miners (gnome.tracker-miners)
- kgx
- kitsas
- leela
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt5.poppler (libsForQt515.poppler ,plasma5Packages.poppler)
- libsForQt512.poppler
- libsForQt514.poppler
- openboard
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.extra-elementary-contracts
- pantheon.gala
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- pdf-quench
- pdf2svg
- pdfgrep
- pdfmod
- pdftag
- perl530Packages.ImageSane
- perl532Packages.ImageSane
- phoc
- poppler
- poppler_gi
- poppler_min
- pympress
- python38Packages.openpaperwork-gtk
- python38Packages.pdftotext
- python38Packages.sane
- python38Packages.sphinxcontrib-bayesnet
- python38Packages.sphinxcontrib-tikz
- python39Packages.openpaperwork-gtk
- python39Packages.pdftotext
- python39Packages.sane
- python39Packages.sphinxcontrib-bayesnet
- python39Packages.sphinxcontrib-tikz
- sane-backends
- sane-frontends
- setzer
- xiccd

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124294` at 20a40fca run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  83 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome.gnome-documents
- googleearth-pro
- grass
- green-pdfviewer
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- ...

  3 packages failed to build:

- mat2 <https://gist.github.com/9f06311565f2e05b2abf4d83e6c6e8e4> (python38Packages.mat2)
- metadata-cleaner <https://gist.github.com/6734ba7ecb3f970686f0c2235abd5867>
- python39Packages.mat2 <https://gist.github.com/86cea9eee0876b66fa1367f5ed643177>

  282 packages skipped due to time constraints:

- adapta-gtk-theme
- aesop
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apvlv
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- bibata-cursors
- bibata-cursors-translucent
- ...

  67 packages built successfully:

- colord
- colord-gtk
- epkowa
- fbida
- fgallery
- gegl_0_4 (gnome.gegl_0_4)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-user-share
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- gnome.nautilus
- tracker-miners (gnome.tracker-miners)
- gnomeExtensions.system-monitor
- haruna
- kgx
- kitsas
- leela
- libinsane
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt5.poppler (libsForQt515.poppler ,plasma5Packages.poppler)
- libsForQt512.poppler
- libsForQt514.poppler
- masterpdfeditor
- masterpdfeditor4
- openboard
- pantheon.elementary-dpms-helper
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pdf-quench
- pdf2svg
- pdfslicer
- perl530Packages.ImageSane
- perl532Packages.ImageSane
- phoc
- poppler
- poppler_gi
- poppler_min
- pympress
- python38Packages.openpaperwork-gtk
- python38Packages.pdftotext
- python38Packages.sane
- python38Packages.sphinxcontrib-bayesnet
- python38Packages.sphinxcontrib-tikz
- python39Packages.openpaperwork-gtk
- python39Packages.pdftotext
- python39Packages.sane
- python39Packages.sphinxcontrib-bayesnet
- python39Packages.sphinxcontrib-tikz
- sane-backends
- sane-frontends
- xiccd

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/poppler/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/libraries/poppler/default.nix:37:3:
```
   |
37 |   name = "poppler-${suffix}-${version}";
   |   ^
```
Near pkgs/development/libraries/poppler/default.nix:38:3:
```
   |
38 |   version = "21.05.0"; # beware: updates often break cups-filters build, check texlive and scribusUnstable too!
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
