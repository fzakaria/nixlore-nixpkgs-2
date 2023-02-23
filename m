From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: prune broken symlinks in `postFixup`
Date: Thu, 23 Feb 2023 00:14:37 +0000
Message-ID: <217322.c1441032870@nixpkgs.nixlore.dev>
In-Reply-To: <217322@nixpkgs.nixlore.dev>
References: <217322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217322#issuecomment-1441032870
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the failures I see from running `nixpkgs-review` are expected.

Result of `nixpkgs-review pr 217322` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.caffeWithCuda
- truecrack-cuda

  4 packages failed to build:

- cudaPackages.tensorrt (cudaPackages.tensorrt_8_4_0)
- python310Packages.tensorflowWithCuda
- python310Packages.tensorrt
- python311Packages.tensorrt

  33 packages built:

- caffeWithCuda
- colmapWithCuda
- cudatoolkit (cudaPackages.cudatoolkit ,cudatoolkit_11)
- cudaPackages.cutensor
- cudaPackages.nccl
- forge
- gpu-burn
- gpu-screen-recorder
- gpu-screen-recorder-gtk
- gromacsCudaMpi
- gwe
- hip-nvidia
- katagoWithCuda
- librealsenseWithCuda
- magma (magma-cuda)
- nvtop
- nvtop-nvidia
- python310Packages.TheanoWithCuda
- python310Packages.cupy
- python310Packages.jaxlibWithCuda
- python310Packages.numbaWithCuda
- python310Packages.pycuda
- python310Packages.pynvml
- python310Packages.pyrealsense2WithCuda
- python310Packages.torchWithCuda
- python311Packages.TheanoWithCuda
- python311Packages.cupy
- python311Packages.jaxlibWithCuda
- python311Packages.pycuda
- python311Packages.pynvml
- python311Packages.pyrealsense2WithCuda
- xgboostWithCuda
- xpraWithNvenc
