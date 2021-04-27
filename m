From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.astropy: unbreak multiple modules
Date: Tue, 27 Apr 2021 16:50:29 +0000
Message-ID: <120874.c827756867@nixpkgs.nixlore.dev>
In-Reply-To: <120874@nixpkgs.nixlore.dev>
References: <120874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120874#issuecomment-827756867
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The spectral-cube error looks to be caused by the radio-beam update (https://github.com/radio-astro-tools/spectral-cube/issues/708) from 5446c0cc1cf5 / #117452

---------------------------

Build report after a86a447a87f3c93cf187e8432da5f32226a3d784:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages built:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.astropy-healpix
- python38Packages.drms
- python38Packages.glymur
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-doctestplus
- python38Packages.pytest-filter-subpackage
- python38Packages.radio_beam
- python38Packages.reproject
- python38Packages.spectral-cube
- python38Packages.sunpy
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.astropy-healpix
- python39Packages.drms
- python39Packages.glymur
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-doctestplus
- python39Packages.pytest-filter-subpackage
- python39Packages.radio_beam
- python39Packages.reproject
- python39Packages.spectral-cube
- python39Packages.sunpy
