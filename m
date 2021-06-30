From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] exiv2: 0.27.3 -> 0.27.4
Date: Wed, 30 Jun 2021 10:44:24 +0000
Message-ID: <128675.c871293466@nixpkgs.nixlore.dev>
In-Reply-To: <128675@nixpkgs.nixlore.dev>
References: <128675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128675#issuecomment-871293466
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128675` at d9461786 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- photoflow

  3 packages failed to build:

- gnome.gnome-documents <https://gist.github.com/27cc6515a8d9d55c6329aa8bcd5b4d0a>
- libsForQt512.kfilemetadata <https://gist.github.com/7da8fb3827d1a48499264de7bcc4476f>
- photivo <https://gist.github.com/54d5719ec84bd7f695cf29755e9484c6>

  111 packages skipped due to time constraints:

- calligra
- darktable
- digikam
- geeqie
- gimp (gimpPlugins.gimp)
- gimpPlugins.gimplensfun
- gimpPlugins.gmic (glimpsePlugins.gmic)
- glimpse (glimpsePlugins.gimp)
- glimpsePlugins.gimplensfun
- gmic-qt-krita
- ...

  48 packages built successfully:

- cataract
- cataract-unstable
- doodle
- exiv2
- gegl_0_4 (gnome.gegl_0_4)
- gexiv2 (gnome.gexiv2)
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-color-manager
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- tracker-miners (gnome.tracker-miners)
- gpscorrelate
- kgx
- libextractor
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kdegraphics-thumbnailers (libsForQt515.kdegraphics-thumbnailers ,plasma5Packages.kdegraphics-thumbnailers)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt5.kfind (libsForQt515.kfind ,plasma5Packages.kfind)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.libkexiv2 (libsForQt515.libkexiv2 ,plasma5Packages.libkexiv2)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- libsForQt512.libkexiv2
- libsForQt514.baloo
- libsForQt514.baloo-widgets
- libsForQt514.kdegraphics-thumbnailers
- libsForQt514.kfilemetadata
- libsForQt514.kfind
- libsForQt514.libkexiv2
- pantheon.elementary-greeter
- pantheon.extra-elementary-contracts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- python38Packages.py3exiv2
- python39Packages.py3exiv2
- rapid-photo-downloader
- variety
- viewnior
- vimiv-qt

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/libraries/exiv2/default.nix:94:0:
```
   |
94 |     description = "A library and command-line utility to manage image metadata";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/exiv2/default.nix:97:5:
```
   |
97 |     maintainers = [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128675` at d9461786 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- vdrPlugins.xineliboutput

  3 packages failed to build:

- libsForQt512.kfilemetadata <https://gist.github.com/c36672dce08d94900de8846606c97f1a>
- nufraw <https://gist.github.com/2f3fc335045defdbf2bc67e9f24d8e4a>
- photivo <https://gist.github.com/05c870dcc1d73a31c1a42cd507b952f4>

  140 packages skipped due to time constraints:

- calligra
- darktable
- digikam
- dropbox-cli
- geeqie
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimpPlugins.exposureBlend
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- ...

  49 packages built successfully:

- cataract
- cataract-unstable
- doodle
- exiv2
- gegl_0_4 (gnome.gegl_0_4)
- gexiv2 (gnome.gexiv2)
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-color-manager
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- tracker-miners (gnome.tracker-miners)
- gpscorrelate
- kgx
- libextractor
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kdegraphics-thumbnailers (libsForQt515.kdegraphics-thumbnailers ,plasma5Packages.kdegraphics-thumbnailers)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt5.kfind (libsForQt515.kfind ,plasma5Packages.kfind)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.libkexiv2 (libsForQt515.libkexiv2 ,plasma5Packages.libkexiv2)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- libsForQt512.libkexiv2
- libsForQt514.baloo
- libsForQt514.baloo-widgets
- libsForQt514.kdegraphics-thumbnailers
- libsForQt514.kfilemetadata
- libsForQt514.kfind
- libsForQt514.libkexiv2
- pantheon.elementary-greeter
- pantheon.extra-elementary-contracts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pdf2djvu
- python38Packages.py3exiv2
- python39Packages.py3exiv2
- rapid-photo-downloader
- variety
- viewnior
- vimiv-qt

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/libraries/exiv2/default.nix:94:0:
```
   |
94 |     description = "A library and command-line utility to manage image metadata";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/exiv2/default.nix:97:5:
```
   |
97 |     maintainers = [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
