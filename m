From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pythonPackages.*: Disable various checkPhases with zero tests run, libgda: Fix building with newest mysql, vtk_{7,8}: Fix compiling
Date: Sun, 10 Jan 2021 19:23:17 +0000
Message-ID: <108799.c757529416@nixpkgs.nixlore.dev>
In-Reply-To: <108799@nixpkgs.nixlore.dev>
References: <108799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108799#issuecomment-757529416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108799` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build and are new build failures:

- appcsxcad: log was empty
- gtkd: log was empty
- libsForQt5.qcsxcad: log was empty
- (libsForQt515.qcsxcad): log was empty
- libsForQt512.qcsxcad: log was empty
- libsForQt514.qcsxcad: log was empty
- openems: log was empty
- python37Packages.python-csxcad: log was empty
- python37Packages.python-openems: log was empty
- python38Packages.python-csxcad: log was empty
- python38Packages.python-openems: log was empty
- python39Packages.python-csxcad: log was empty
- python39Packages.python-openems: log was empty
- tilix: log was empty

73 packages built:

- ants
- c3d
- cq-editor
- csxcad
- datasette (python38Packages.datasette)
- dockbarx
- elastix
- ezminc
- gdcm
- glom
- gnome3.anjuta
- libgda (gnome3.libgda)
- gtkpod
- gtranslator
- horizon-eda
- i3altlayout
- inkcut
- inkscape-extensions.inkcut
- itk
- itk4
- libgdamm
- mirtk
- mitmproxy (python38Packages.mitmproxy)
- pantheon.elementary-music
- python37Packages.asgiref
- python37Packages.cadquery
- python37Packages.channels
- python37Packages.channels-redis
- python37Packages.clifford
- python37Packages.daphne
- python37Packages.datasette
- python37Packages.dicom2nifti
- python37Packages.django_3
- python37Packages.enamlx
- python37Packages.gdcm
- python37Packages.mayavi
- python37Packages.mitmproxy
- python37Packages.nixpkgs
- python37Packages.pythonocc-core
- python37Packages.vtk (python37Packages.vtk_7)
- python37Packages.vtk_8
- python38Packages.asgiref
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.clifford
- python38Packages.daphne
- python38Packages.dicom2nifti
- python38Packages.django_3
- python38Packages.enamlx
- python38Packages.gdcm
- python38Packages.mayavi
- python38Packages.nixpkgs
- python38Packages.pythonocc-core
- python38Packages.vtk (python38Packages.vtk_7)
- python38Packages.vtk_8
- python39Packages.asgiref
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.daphne
- python39Packages.dicom2nifti
- python39Packages.django_3
- python39Packages.enamlx
- python39Packages.gdcm
- python39Packages.mitmproxy
- python39Packages.nixpkgs
- python39Packages.pythonocc-core
- python39Packages.vtk (python39Packages.vtk_7)
- python39Packages.vtk_8
- raiseorlaunch
- remarkable-mouse
- sequeler
- urlwatch
- xfce.xfce4-dockbarx-plugin (xfce.xfce4_dockbarx_plugin)
