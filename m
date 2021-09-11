From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocl-icd: update platforms, remove outdated postPatch
Date: Sat, 11 Sep 2021 04:10:09 +0000
Message-ID: <137342.c917335458@nixpkgs.nixlore.dev>
In-Reply-To: <137342@nixpkgs.nixlore.dev>
References: <137342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137342#issuecomment-917335458
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137342` at d5487d81 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- beignet
- clmagma
- forge
- luxcorerender

  2 packages failed to build:

- cl <https://gist.github.com/2e88df57cd09fe87b25085e05a7f7b87>
- wings <https://gist.github.com/8ae702a9751207a4f2ada08ed29d5c39>

  4 packages skipped due to time constraints:

- arrayfire
- python38Packages.pymc3
- python39Packages.pymc3
- sdrangel

  30 packages built successfully:

- cgminer
- clblas
- clinfo
- coretoppings
- darktable
- hashcat
- leela-zero
- mandelbulber
- ocl-icd
- opencl-info
- opensubdiv
- pyrit
- python38Packages.Theano (python38Packages.TheanoWithoutCuda)
- python38Packages.libgpuarray
- python38Packages.loo-py
- python38Packages.pyopencl
- python38Packages.reikna
- python38Packages.sasmodels
- python39Packages.Theano (python39Packages.TheanoWithoutCuda)
- python39Packages.libgpuarray
- python39Packages.loo-py
- python39Packages.pyopencl
- python39Packages.reikna
- python39Packages.sasmodels
- sycl-info
- virtualgl
- virtualglLib
- waifu2x-converter-cpp
- wf-recorder
- wifite2

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137342` at d5487d81 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- scallion

  17 packages skipped due to time constraints:

- blender
- darktable
- ethminer (ethminer-cuda)
- forge
- luxcorerender
- mandelbulber
- pipelight
- playonlinux
- python38Packages.TheanoWithCuda
- python38Packages.pymc3
- ...

  46 packages built successfully:

- arrayfire
- beignet
- bumblebee
- cgminer
- cl
- clblas
- clfft
- clinfo
- clmagma
- clpeak
- computecpp
- computecpp-unwrapped
- coretoppings
- driversi686Linux.beignet
- ethminer-free
- fahclient
- geekbench
- hashcat
- katago
- leela-zero
- lutris
- lutris-free
- ocl-icd
- opencl-info
- opensubdiv
- pyrit
- python38Packages.Theano (python38Packages.TheanoWithoutCuda)
- python38Packages.libgpuarray
- python38Packages.loo-py
- python38Packages.pyopencl
- python38Packages.reikna
- python38Packages.sasmodels
- python39Packages.Theano (python39Packages.TheanoWithoutCuda)
- python39Packages.libgpuarray
- python39Packages.loo-py
- python39Packages.pyopencl
- python39Packages.reikna
- python39Packages.sasmodels
- sycl-info
- virtualgl
- virtualglLib
- waifu2x-converter-cpp
- wf-recorder
- wifite2
- wings
- xmr-stak

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/ocl-icd/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `addOpenGLRunpath`.
Near pkgs/development/libraries/ocl-icd/default.nix:1:61:
```
  |
1 | { pkgs, lib, stdenv, fetchFromGitHub, ruby, opencl-headers, addOpenGLRunpath }:
  |                                                             ^
```
