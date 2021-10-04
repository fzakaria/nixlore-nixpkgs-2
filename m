From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport release 21.05]: newlib: Add parameter for "nano" variant
Date: Mon, 04 Oct 2021 18:41:31 +0000
Message-ID: <140507.c933753559@nixpkgs.nixlore.dev>
In-Reply-To: <140507@nixpkgs.nixlore.dev>
References: <140507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140507#issuecomment-933753559
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140507` at 92162ff8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- betaflight <https://gist.github.com/0e1b5672edbc38ac62a7690159a5bc8a>
- inav <https://gist.github.com/eed81e4b609408eb8cb2088b9d6d54f1>

  6 packages built successfully:

- armTrustedFirmwareTools
- axoloti
- fusee-launcher
- gnuk
- newlib
- newlib-nano

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/misc/newlib/default.nix:25:3:
```
   |
25 |   configureFlags = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/misc/newlib/default.nix:25:3:
```
   |
25 |   configureFlags = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 140507` at 92162ff8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
