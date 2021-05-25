From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fiona: 1.8.18 -> 1.8.19
Date: Tue, 25 May 2021 10:20:05 +0000
Message-ID: <124359.c847746477@nixpkgs.nixlore.dev>
In-Reply-To: <124359@nixpkgs.nixlore.dev>
References: <124359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124359#issuecomment-847746477
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124359` at b26eb2e2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.geopandas
- python39Packages.osmnx

  1 package skipped due to time constraints:

- python39Packages.cartopy

  3 packages built successfully:

- python38Packages.cartopy
- python38Packages.fiona
- python39Packages.fiona

--------

Result of `nixpkgs-review pr 124359` at b26eb2e2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.geopandas
- python39Packages.osmnx

  4 packages failed to build:

- python38Packages.cartopy <https://gist.github.com/2e76a60e90b54d5b1f9fa7f6a2d4cf29>
- python38Packages.fiona <https://gist.github.com/068b6ed50bbeb2515e8a2ecd11e26a00>
- python39Packages.cartopy <https://gist.github.com/78e7e46a2d3586be72a111b885f950e0>
- python39Packages.fiona <https://gist.github.com/c539c9ff06f182c4fc143d7739eed84a>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
