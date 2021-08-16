From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-clhpp: 2.0.12 -> 2.0.15
Date: Mon, 16 Aug 2021 03:10:07 +0000
Message-ID: <134226.c899182211@nixpkgs.nixlore.dev>
In-Reply-To: <134226@nixpkgs.nixlore.dev>
References: <134226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134226#issuecomment-899182211
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134226` at 24ab0321 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- forge

  1 package failed to build:

- opencl-info <https://gist.github.com/c9b80243ff253d2e213930c4a6af06d0>

  5 packages built successfully:

- arrayfire
- mandelbulber
- opencl-clhpp
- virtualgl
- virtualglLib

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/opencl-clhpp/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134226` at 24ab0321 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ethminer-free <https://gist.github.com/aead90ab7aeeb31ea1cfedbb2a880f00>
- opencl-info <https://gist.github.com/42bc077f3592175b7c3c9ba695d01266>

  2 packages skipped due to time constraints:

- ethminer (ethminer-cuda)
- forge

  8 packages built successfully:

- arrayfire
- bumblebee
- clfft
- clpeak
- mandelbulber
- opencl-clhpp
- virtualgl
- virtualglLib

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/opencl-clhpp/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
