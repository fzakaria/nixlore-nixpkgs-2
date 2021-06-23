From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzip: 1.7.3 -> 1.8.0
Date: Wed, 23 Jun 2021 10:23:50 +0000
Message-ID: <127878.c866718684@nixpkgs.nixlore.dev>
In-Reply-To: <127878@nixpkgs.nixlore.dev>
References: <127878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127878#issuecomment-866718684
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127878` at b13343b0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- pulseeffects-legacy
- pulseeffects-pw

  6 packages failed to build:

- libsForQt512.kfilemetadata <https://gist.github.com/84aceab5658a316f5723371e5e2bf724>
- pgloader <https://gist.github.com/d2855c14542ba1fcd3b2d356c01d3d49>
- sit <https://gist.github.com/621b7a8c9d0f3d1afe20298feb961b0d>
- vcv-rack <https://gist.github.com/98cab4b4ada53423e90d81c0ac63e744>
- yuzu-ea <https://gist.github.com/52343bb8dd0da63168be1b9bec8a41e1>
- yuzu-mainline <https://gist.github.com/5e234e8970faec534cd281e60177e771>

  111 packages skipped due to time constraints:

- ahoviewer
- calligra
- collectd
- collectd-data
- digikam
- dsview
- freedink
- gImageReader
- gimp (gimpPlugins.gimp)
- gimpPlugins.gimplensfun
- ...

  53 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php80)
- arcanist
- bookstack
- drush
- ebook_tools
- haskellPackages.LibZip
- haskellPackages.bindings-libzip
- icingaweb2
- ideviceinstaller
- idevicerestore
- libsForQt5.baloo (libsForQt515.baloo ,plasma5Packages.baloo)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.dragon (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- libsForQt5.kfind (libsForQt515.kfind ,plasma5Packages.kfind)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-browser-integration (libsForQt515.plasma-browser-integration ,plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- libsForQt514.baloo
- libsForQt514.baloo-widgets
- libsForQt514.dragon
- libsForQt514.kfilemetadata
- libsForQt514.kfind
- libsigrok
- libsigrok-0-3-0
- libsigrok4dsl
- libsigrokdecode
- libykneomgr
- libzip
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- nxpmicro-mfgtools
- phoronix-test-suite
- php74
- runzip
- sc-im
- sigrok-cli
- taisei
- tiscamera
- tldr
- wp-cli
- yle-dl

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/libzip/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libzip/default.nix:41:3:
```
   |
41 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
