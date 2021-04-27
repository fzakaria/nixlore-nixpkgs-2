From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.astropy: unbreak multiple modules
Date: Tue, 27 Apr 2021 15:22:56 +0000
Message-ID: <120874.c827695453@nixpkgs.nixlore.dev>
In-Reply-To: <120874@nixpkgs.nixlore.dev>
References: <120874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120874#issuecomment-827695453
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120874` at 3ac996e8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.spectral-cube <https://gist.github.com/49867e8acad2f2476f539310f559ddd1>
- python38Packages.sunpy <https://gist.github.com/8c7838978ac383666243e663c1e2a9d3>
- python39Packages.spectral-cube <https://gist.github.com/c0e59e471ad197670849cb7b1d37c0d5>
- python39Packages.sunpy <https://gist.github.com/1cda3a1a670593cd3b1b9c89b537de74>

  20 packages built successfully:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.astropy-healpix
- python38Packages.drms
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-doctestplus
- python38Packages.pytest-filter-subpackage
- python38Packages.radio_beam
- python38Packages.reproject
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.astropy-healpix
- python39Packages.drms
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-doctestplus
- python39Packages.pytest-filter-subpackage
- python39Packages.radio_beam
- python39Packages.reproject

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120874` at 3ac996e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.spectral-cube <https://gist.github.com/ade363e47a28b3accf6db4c7ddc8c9ab>
- python38Packages.sunpy <https://gist.github.com/896bf303b2da15d07e5888cfdaa04443>
- python39Packages.spectral-cube <https://gist.github.com/237107c296c6c515eb6b7ef8bfd87f2b>
- python39Packages.sunpy <https://gist.github.com/d7957186f2916efd4c2ce69be30c6d50>

  20 packages built successfully:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.astropy-healpix
- python38Packages.drms
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-doctestplus
- python38Packages.pytest-filter-subpackage
- python38Packages.radio_beam
- python38Packages.reproject
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.astropy-healpix
- python39Packages.drms
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-doctestplus
- python39Packages.pytest-filter-subpackage
- python39Packages.radio_beam
- python39Packages.reproject

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
