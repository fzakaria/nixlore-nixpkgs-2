From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exempi: disable tests for i686
Date: Mon, 24 May 2021 19:59:45 +0000
Message-ID: <124288.c847297520@nixpkgs.nixlore.dev>
In-Reply-To: <124288@nixpkgs.nixlore.dev>
References: <124288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124288#issuecomment-847297520
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124288` at d194bbe2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- gnome.gnome-documents

  34 packages built successfully:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- cinnamon.nemo
- exempi
- gnome-photos (gnome.gnome-photos)
- gnome.eog
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- tracker-miners (gnome.tracker-miners)
- img2pdf (python38Packages.img2pdf)
- kgx
- mate.atril
- mate.caja
- mate.caja-extensions
- mate.engrampa
- mate.eom
- mate.mate-user-share
- mate.python-caja
- ocrmypdf
- pantheon.extra-elementary-contracts
- pdfarranger
- phosh
- python38Packages.pikepdf
- python38Packages.python-xmp-toolkit
- python39Packages.img2pdf
- python39Packages.pikepdf
- python39Packages.python-xmp-toolkit
- tellico

--------

Result of `nixpkgs-review pr 124288` at d194bbe2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- gnome.gnome-documents

  2 packages skipped due to time constraints:

- dropbox-cli
- mate.caja-dropbox

  36 packages built successfully:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.nemo
- exempi
- gnome-photos (gnome.gnome-photos)
- gnome.eog
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- tracker-miners (gnome.tracker-miners)
- img2pdf (python38Packages.img2pdf)
- kgx
- mate.atril
- mate.caja
- mate.caja-extensions
- mate.caja-with-extensions
- mate.engrampa
- mate.eom
- mate.mate-user-share
- mate.python-caja
- ocrmypdf
- pantheon.extra-elementary-contracts
- pdfarranger
- phosh
- python38Packages.pikepdf
- python38Packages.python-xmp-toolkit
- python39Packages.img2pdf
- python39Packages.pikepdf
- python39Packages.python-xmp-toolkit
- tellico

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/exempi/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, expat, zlib, boost, libiconv, darwin }:
  |                          ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/exempi/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
