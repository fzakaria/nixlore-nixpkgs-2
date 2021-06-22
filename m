From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poppler: 21.05.0 -> 21.06.01
Date: Tue, 22 Jun 2021 22:36:47 +0000
Message-ID: <127832.c866382384@nixpkgs.nixlore.dev>
In-Reply-To: <127832@nixpkgs.nixlore.dev>
References: <127832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127832#issuecomment-866382384
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127832` at 004970b1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- grass
- green-pdfviewer
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- odpdown
- python38Packages.pygmt
- python39Packages.pygmt
- qlandkartegt
- spring
- springLobby

  1 package failed to build:

- libsForQt512.kfilemetadata <https://gist.github.com/3c7d75de28fba09868e85a825ac6ba35>

  314 packages skipped due to time constraints:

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

  55 packages built successfully:

- aesop
- anystyle-cli
- colord
- colord-gtk
- diff-pdf
- epkowa
- fbida
- fgallery
- gnome.gnome-color-manager
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-user-share
- gnome.nautilus
- tracker-miners (gnome.tracker-miners)
- haskellPackages.bindings-sane
- haskellPackages.gi-poppler
- leela
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt5.poppler (libsForQt515.poppler ,plasma5Packages.poppler)
- libsForQt5.poppler_0_61 (libsForQt515.poppler_0_61 ,plasma5Packages.poppler_0_61)
- libsForQt512.poppler
- libsForQt512.poppler_0_61
- libsForQt514.baloo
- libsForQt514.baloo-widgets
- libsForQt514.kfilemetadata
- libsForQt514.poppler
- libsForQt514.poppler_0_61
- pdf-quench
- pdf2svg
- pdfgrep
- pdfmod
- pdfsandwich
- pdftag
- perl530Packages.ImageSane
- perl532Packages.ImageSane
- poppler
- poppler_0_61
- poppler_gi
- poppler_min
- poppler_utils
- pqiv
- pympress
- python38Packages.openpaperwork-gtk
- python38Packages.pdf2image
- python38Packages.pdftotext
- python38Packages.sane
- python39Packages.openpaperwork-gtk
- python39Packages.pdf2image
- python39Packages.pdftotext
- python39Packages.sane
- sane-backends
- sane-frontends
- scanbd
- setzer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127832` at 004970b1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- googleearth-pro
- grass
- green-pdfviewer
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- odpdown

  2 packages failed to build:

- libsForQt512.kfilemetadata <https://gist.github.com/04c9bb4985934fe7661b54bfd1201e08>
- masterpdfeditor <https://gist.github.com/7dcd3c45e34f49fce28694ed01b421ed>

  388 packages skipped due to time constraints:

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

  51 packages built successfully:

- aesop
- anystyle-cli
- colord
- colord-gtk
- epkowa
- fbida
- fgallery
- gegl_0_4 (gnome.gegl_0_4)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-user-share
- gnome.nautilus
- tracker-miners (gnome.tracker-miners)
- leela
- libinsane
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt5.poppler (libsForQt515.poppler ,plasma5Packages.poppler)
- libsForQt5.poppler_0_61 (libsForQt515.poppler_0_61 ,plasma5Packages.poppler_0_61)
- libsForQt512.poppler
- libsForQt512.poppler_0_61
- libsForQt514.kfilemetadata
- libsForQt514.poppler
- libsForQt514.poppler_0_61
- masterpdfeditor4
- pdf-quench
- pdf2svg
- pdfarranger
- pdfmod
- pdfsandwich
- pdftag
- perl530Packages.ImageSane
- perl532Packages.ImageSane
- poppler
- poppler_0_61
- poppler_gi
- poppler_min
- poppler_utils
- pympress
- python38Packages.openpaperwork-gtk
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pdf2image
- python38Packages.pdftotext
- python38Packages.sane
- python39Packages.openpaperwork-gtk
- python39Packages.pdf2image
- python39Packages.pdftotext
- python39Packages.sane
- sane-backends
- sane-frontends
- setzer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
