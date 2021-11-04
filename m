From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sunpy: upgrade and fix build
Date: Thu, 04 Nov 2021 18:40:56 +0000
Message-ID: <144276.c961317117@nixpkgs.nixlore.dev>
In-Reply-To: <144276@nixpkgs.nixlore.dev>
References: <144276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144276#issuecomment-961317117
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144276` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.spectral-cube
- python39Packages.spectral-cube

  30 packages built:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.astropy
- python38Packages.astropy-healpix
- python38Packages.astroquery
- python38Packages.drms
- python38Packages.parfive
- python38Packages.pyavm
- python38Packages.pyerfa
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.radio_beam
- python38Packages.reproject
- python38Packages.sunpy
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.astropy
- python39Packages.astropy-healpix
- python39Packages.astroquery
- python39Packages.drms
- python39Packages.parfive
- python39Packages.pyavm
- python39Packages.pyerfa
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.radio_beam
- python39Packages.reproject
- python39Packages.sunpy

`python39Packages.spectral-cube` seems to build fine on master. Can you also fix it @mweinelt ?
