From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn_cudatookit_11: add $ORIGIN/ to library RPATHs
Date: Sun, 14 Feb 2021 11:01:01 +0000
Message-ID: <113105.c778761456@nixpkgs.nixlore.dev>
In-Reply-To: <113105@nixpkgs.nixlore.dev>
References: <113105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113105#issuecomment-778761456
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113105` at 8dad19ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python39Packages.pytorchWithCuda
- python39Packages.tensorflowWithCuda

  24 packages failed to build:

- cudnn (cudnn_cudatoolkit_10 ,cudnn_cudatoolkit_10_2)
- cudnn6_cudatoolkit_8
- cudnn_cudatoolkit_10_0
- cudnn_cudatoolkit_10_1
- cudnn_cudatoolkit_11 (cudnn_cudatoolkit_11_2)
- cudnn_cudatoolkit_11_0
- cudnn_cudatoolkit_11_1
- cudnn_cudatoolkit_7
- cudnn_cudatoolkit_7_5
- cudnn_cudatoolkit_8
- cudnn_cudatoolkit_9 (cudnn_cudatoolkit_9_2)
- cudnn_cudatoolkit_9_0
- cudnn_cudatoolkit_9_1
- katagoWithCuda
- python37Packages.TheanoWithCuda
- python37Packages.cupy
- python37Packages.pytorchWithCuda
- python37Packages.tensorflowWithCuda
- python38Packages.TheanoWithCuda
- python38Packages.cupy
- python38Packages.pytorchWithCuda
- python38Packages.tensorflowWithCuda
- python39Packages.TheanoWithCuda
- python39Packages.cupy

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/science/math/cudnn/generic.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
