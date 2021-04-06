From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dtc: add yaml support and enable tests
Date: Tue, 06 Apr 2021 23:54:00 +0000
Message-ID: <118700.c814505598@nixpkgs.nixlore.dev>
In-Reply-To: <118700@nixpkgs.nixlore.dev>
References: <118700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118700#issuecomment-814505598
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118700` at a8ddf1dd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odroid-xu3-bootloader

  1 package failed to build:

- crosvm <https://gist.github.com/8c2a7798d9b77fb96e387e25a2db9492>

  1 package skipped due to time constraints:

- ubootRockPro64

  24 packages built successfully:

- bareboxTools
- cloud-hypervisor
- diffoscope
- dtc
- fwts
- python38Packages.libfdt
- python39Packages.libfdt
- spike
- ubootBananaPim64
- ubootNanoPCT4
- ubootOdroidC2
- ubootOrangePiZeroPlus2H5
- ubootPine64
- ubootPine64LTS
- ubootPinebook
- ubootPinebookPro
- ubootQemuAarch64
- ubootROCPCRK3399
- ubootRaspberryPi3_64bit
- ubootRaspberryPi4_64bit
- ubootRock64
- ubootRockPi4
- ubootSopine
- ubootTools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118700` at a8ddf1dd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odroid-xu3-bootloader

  1 package failed to build:

- crosvm <https://gist.github.com/05cb92f4691a418ca3fb81f2c03bda4e>

  8 packages built successfully:

- bareboxTools
- diffoscope
- dtc
- fwts
- python38Packages.libfdt
- python39Packages.libfdt
- spike
- ubootTools

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/dtc/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2; # dtc itself is GPLv2, libfdt is dual GPL/BSD
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
