From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyside2: 5.15.2 -> 5.15.5
Date: Tue, 21 Jun 2022 11:11:30 +0000
Message-ID: <178318.c1161601654@nixpkgs.nixlore.dev>
In-Reply-To: <178318@nixpkgs.nixlore.dev>
References: <178318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178318#issuecomment-1161601654
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK we are not doing a python-updates run right now, so this must go to master.

Changed the PR target and rebased my branch.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- freecad
- python310Packages.tumpa
- python39Packages.tumpa

  18 packages built:

- cutter
- hydrus
- napari (python310Packages.napari)
- onionshare-gui
- patray
- python310Packages.magicgui
- python310Packages.napari-npe2
- python310Packages.pyside2
- python310Packages.pyside2-tools
- python310Packages.shiboken2
- python39Packages.magicgui
- python39Packages.napari
- python39Packages.napari-npe2
- python39Packages.pyside2
- python39Packages.pyside2-tools
- python39Packages.shiboken2
- sl1-to-photon
- syncplay
