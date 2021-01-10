From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pythonPackages.*: Disable various checkPhases with zero tests run, libgda: Fix building with newest mysql, vtk_{7,8}: Fix compiling
Date: Sun, 10 Jan 2021 19:02:13 +0000
Message-ID: <108799.c757526302@nixpkgs.nixlore.dev>
In-Reply-To: <108799@nixpkgs.nixlore.dev>
References: <108799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108799#issuecomment-757526302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108799` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  31 packages failed to build and are new build failures:

- ants: log was empty
- c3d: log was empty
- elastix: log was empty
- ezminc: log was empty
- gdcm: log was empty
- inkcut: log was empty
- inkscape-extensions.inkcut: log was empty
- itk: log was empty
- itk4: log was empty
- mnemosyne: log https://termbin.com/scc9 <https://termbin.com/scc9>
- python37Packages.cadquery: log was empty
- python37Packages.dicom2nifti: log was empty
- python37Packages.enamlx: log was empty
- python37Packages.gdcm: log was empty
- python37Packages.mayavi: log was empty
- python37Packages.pythonocc-core: log was empty
- python37Packages.vtk: log https://termbin.com/3km6 <https://termbin.com/3km6>
- python37Packages.vtk_8: log https://termbin.com/w2jw <https://termbin.com/w2jw>
- python38Packages.dicom2nifti: log was empty
- python38Packages.enamlx: log was empty
- python38Packages.gdcm: log was empty
- python38Packages.mayavi: log was empty
- python38Packages.pythonocc-core: log was empty
- python38Packages.vtk: log https://termbin.com/wfmj <https://termbin.com/wfmj>
- python38Packages.vtk_8: log https://termbin.com/nvmq <https://termbin.com/nvmq>
- python39Packages.dicom2nifti: log was empty
- python39Packages.enamlx: log was empty
- python39Packages.gdcm: log was empty
- python39Packages.pythonocc-core: log was empty
- python39Packages.vtk: log https://termbin.com/eqmk <https://termbin.com/eqmk>
- python39Packages.vtk_8: log https://termbin.com/1v4k <https://termbin.com/1v4k>

24 packages built:

- anki
- appdaemon
- gdbgui
- python37Packages.asyncio-dgram
- python37Packages.clifford
- python37Packages.flask-socketio
- python37Packages.nixpkgs
- python37Packages.python-engineio
- python37Packages.python-socketio
- python37Packages.pywizlight
- python38Packages.asyncio-dgram
- python38Packages.clifford
- python38Packages.flask-socketio
- python38Packages.nixpkgs
- python38Packages.python-engineio
- python38Packages.python-socketio
- python38Packages.pywizlight
- python39Packages.asyncio-dgram
- python39Packages.flask-socketio
- python39Packages.nixpkgs
- python39Packages.python-engineio
- python39Packages.python-socketio
- python39Packages.pywizlight
- urlwatch
