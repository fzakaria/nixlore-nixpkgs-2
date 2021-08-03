From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils-unwrapped: expose if built with ld.gold
Date: Tue, 03 Aug 2021 17:42:10 +0000
Message-ID: <132538.c892036908@nixpkgs.nixlore.dev>
In-Reply-To: <132538@nixpkgs.nixlore.dev>
References: <132538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132538#issuecomment-892036908
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132538` at c664979c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- simavr
- tinygo

  19 packages built successfully:

- armTrustedFirmwareAllwinner
- armTrustedFirmwareQemu
- armTrustedFirmwareRK3328
- armTrustedFirmwareRK3399
- armTrustedFirmwareS905
- gnuk
- ubootBananaPim64
- ubootNanoPCT4
- ubootOdroidC2
- ubootOrangePiZeroPlus2H5
- ubootPine64
- ubootPine64LTS
- ubootPinebook
- ubootPinebookPro
- ubootROCPCRK3399
- ubootRock64
- ubootRockPi4
- ubootRockPro64
- ubootSopine

--------

Result of `nixpkgs-review pr 132538` at c664979c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- betaflight <https://gist.github.com/8a88948910c58391125dc09b37610652>
- inav <https://gist.github.com/2d3c4b7fc55ad9f5269178fc8e4fb7b9>

  20 packages skipped due to time constraints:

- grapejuice
- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- playonlinux
- simavr
- tinygo
- wine (winePackages.full)
- wine-staging
- ...

  4 packages built successfully:

- armTrustedFirmwareTools
- axoloti
- fusee-launcher
- gnuk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
