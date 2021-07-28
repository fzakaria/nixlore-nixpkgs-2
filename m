From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-21.05] poppler: 21.05.0 -> 21.06.01
Date: Wed, 28 Jul 2021 13:46:50 +0000
Message-ID: <131806.c888322777@nixpkgs.nixlore.dev>
In-Reply-To: <131806@nixpkgs.nixlore.dev>
References: <131806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131806#issuecomment-888322777
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131806` at 2a9cad50 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- grass
- green-pdfviewer
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- natron
- odpdown
- python38Packages.pygmt
- python39Packages.pygmt
- qlandkartegt
- spring
- springLobby

  1 package failed to build:

- libsForQt512.kfilemetadata <https://gist.github.com/1f6405540adf3c380747d5f3687e255b>

  315 packages skipped due to time constraints:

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

Result of `nixpkgs-review pr 131806` at 2a9cad50 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- googleearth-pro
- grass
- green-pdfviewer
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- natron
- odpdown

  1 package failed to build:

- libsForQt512.kfilemetadata <https://gist.github.com/f2854fc13ca9bb9916b34c996f87641e>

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

  52 packages built successfully:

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
- masterpdfeditor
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

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/poppler/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
