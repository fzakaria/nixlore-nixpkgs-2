From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtorch-bin: remove dependency on nvidia_x11, fix passthru test
Date: Mon, 15 Feb 2021 18:12:31 +0000
Message-ID: <113210.c779382402@nixpkgs.nixlore.dev>
In-Reply-To: <113210@nixpkgs.nixlore.dev>
References: <113210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113210#issuecomment-779382402
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113210` at 6a0a0bac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python39Packages.ignite
- python39Packages.pytorchWithCuda

  25 packages failed to build:

- cudatoolkit <https://gist.github.com/cb6cf10bf098828b3cc09d8f45a26a10>
- cudnn <https://gist.github.com/dfa39a210a159e993ac6590d4d86b92a>
- ethminer <https://gist.github.com/0fc0aa49b08bb6cebf6ea37ad8d6e8c4>
- firestarter <https://gist.github.com/709be3039ca2982cbca1a9d99ebd07e0>
- forge <https://gist.github.com/e958f3456b15018d891e51eb33f36c6f>
- librealsenseWithCuda <https://gist.github.com/1477dfbc3bd19937423fdf6742f68eca>
- magma <https://gist.github.com/d3aafe2bf8137bd265762fb5db39caf3>
- nccl <https://gist.github.com/37459df2efb0c42d7bc3c51eb128bb2a>
- nvtop <https://gist.github.com/f5ed2a678d7719b4772984a222221d64>
- python37Packages.TheanoWithCuda <https://gist.github.com/4095bad1cea1c6234f1933f4b6a1882e>
- python37Packages.ignite <https://gist.github.com/e897a42ecaeabac4b18a2fddbfb780fc>
- python37Packages.pycuda <https://gist.github.com/2732afeac28f894e8147f0738906010f>
- python37Packages.pynvml <https://gist.github.com/b609ebaa358c93ea2ad188c1a7cd8a1d>
- python37Packages.pyrealsense2WithCuda <https://gist.github.com/9d7f244b07402b25c2bd9c91a1863060>
- python37Packages.pytorchWithCuda <https://gist.github.com/0ccc112be1a6e1378d29764681baeb9e>
- python38Packages.TheanoWithCuda <https://gist.github.com/07b1350f2b3edf199a6218c8cdb23abe>
- python38Packages.ignite <https://gist.github.com/1ebe0e075e1a63d0e5bed3a93b8fcdc9>
- python38Packages.pycuda <https://gist.github.com/3fca8435efe70c2ee042416af0e5912f>
- python38Packages.pynvml <https://gist.github.com/4ee569b8515f7b2e2271f68968a1ce26>
- python38Packages.pyrealsense2WithCuda <https://gist.github.com/108fc4b8250b9a86a0916666c3428510>
- python38Packages.pytorchWithCuda <https://gist.github.com/ca086a9dcb9b746d24c7c3e191a51a26>
- python39Packages.TheanoWithCuda <https://gist.github.com/24bd2a5d4c52f69e4b6752df05d30f6c>
- python39Packages.pycuda <https://gist.github.com/e9ee4b653b02aadcda1a8ae7000610d3>
- python39Packages.pynvml <https://gist.github.com/4eae44011bf9572e5353e037ecc9030b>
- python39Packages.pyrealsense2WithCuda <https://gist.github.com/37d9dd721db2c3bf03b5f88fb876486f>

  1 package built:

- libtorch-bin <https://gist.github.com/68056c1e0096cec4e9bbf102ce61cc22>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/science/math/libtorch/bin.nix:116:3:
```
    |
116 |   meta = with lib; {
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/science/math/libtorch/bin.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```
