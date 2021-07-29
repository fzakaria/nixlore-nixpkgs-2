From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: Add lib/static outputs, remove reference to gcc
Date: Thu, 29 Jul 2021 08:43:27 +0000
Message-ID: <131868.c888926361@nixpkgs.nixlore.dev>
In-Reply-To: <131868@nixpkgs.nixlore.dev>
References: <131868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131868#issuecomment-888926361
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131868` at aeed03b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- vdrPlugins.xineliboutput

  2 packages failed to build:

- libsForQt512.kfilemetadata <https://gist.github.com/a4a9444e18750efa28a98780c2e76ec2>
- photivo <https://gist.github.com/d700054317e212e1005ee1227220e135>

  148 packages skipped due to time constraints:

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

  44 packages built successfully:

- cataract
- cataract-unstable
- doodle
- exiv2
- gegl
- gexiv2 (gnome.gexiv2)
- gnome.gnome-color-manager
- gpscorrelate
- libextractor
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kdegraphics-thumbnailers (libsForQt515.kdegraphics-thumbnailers ,plasma5Packages.kdegraphics-thumbnailers)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt5.kfind (libsForQt515.kfind ,plasma5Packages.kfind)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.libkexiv2 (libsForQt515.libkexiv2 ,plasma5Packages.libkexiv2)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- libsForQt512.libkexiv2
- libsForQt514.baloo
- libsForQt514.baloo-widgets
- libsForQt514.kdegraphics-thumbnailers
- libsForQt514.kfilemetadata
- libsForQt514.kfind
- libsForQt514.libkexiv2
- nufraw
- nufraw-thumbnailer
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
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
Near pkgs/development/libraries/exiv2/default.nix:106:0:
```
    |
106 |     description = "A library and command-line utility to manage image metadata";
    | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/exiv2/default.nix:109:5:
```
    |
109 |     maintainers = [ ];
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131868` at aeed03b6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- photoflow
- siril

  2 packages failed to build:

- libsForQt512.kfilemetadata <https://gist.github.com/be2e8240872074610ec599891db0b243>
- photivo <https://gist.github.com/f71e30f1e85437eb06857350b63180b1>

  120 packages skipped due to time constraints:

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

  42 packages built successfully:

- cataract
- cataract-unstable
- doodle
- exiv2
- gegl
- gexiv2 (gnome.gexiv2)
- gnome.gnome-color-manager
- gpscorrelate
- libextractor
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.dragon (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kdegraphics-thumbnailers (libsForQt515.kdegraphics-thumbnailers ,plasma5Packages.kdegraphics-thumbnailers)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt5.kfind (libsForQt515.kfind ,plasma5Packages.kfind)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.libkexiv2 (libsForQt515.libkexiv2 ,plasma5Packages.libkexiv2)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-browser-integration (libsForQt515.plasma-browser-integration ,plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- libsForQt512.libkexiv2
- libsForQt514.baloo
- libsForQt514.baloo-widgets
- libsForQt514.kdegraphics-thumbnailers
- libsForQt514.kfilemetadata
- libsForQt514.kfind
- libsForQt514.libkexiv2
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- python38Packages.py3exiv2
- python39Packages.py3exiv2
- rapid-photo-downloader
- variety
- viewnior
- vimiv-qt

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/exiv2/default.nix:109:5:
```
    |
109 |     maintainers = [ ];
    |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/libraries/exiv2/default.nix:106:0:
```
    |
106 |     description = "A library and command-line utility to manage image metadata";
    | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
