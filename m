From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudatoolkit: reintroduce version 11.7.0 to master
Date: Wed, 05 Oct 2022 04:17:43 +0000
Message-ID: <185557.c1267916716@nixpkgs.nixlore.dev>
In-Reply-To: <185557@nixpkgs.nixlore.dev>
References: <185557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185557#issuecomment-1267916716
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: this run is a little wonky since NIXPKGS_ALLOW_BROKEN was not set, running a new nixpkgs-review now.

Result of `nixpkgs-review pr 185557` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- cudaPackages.nvidia_driver
- python310Packages.cupy
- python39Packages.cupy
- truecrack-cuda

  9 packages failed to build:

- cudaPackages.tensorrt (cudaPackages.tensorrt_8_4_0)
- ethminer (ethminer-cuda)
- mathematica-cuda
- python310Packages.numbaWithCuda
- python310Packages.pyrealsense2WithCuda
- python310Packages.tensorrt
- python39Packages.numbaWithCuda
- python39Packages.pyrealsense2WithCuda
- python39Packages.tensorrt

  59 packages built:

- colmapWithCuda
- cudaPackages.cuda_cccl
- cudaPackages.cuda_cudart
- cudaPackages.cuda_cuobjdump
- cudaPackages.cuda_cupti
- cudaPackages.cuda_cuxxfilt
- cudaPackages.cuda_demo_suite
- cudaPackages.cuda_documentation
- cudaPackages.cuda_gdb
- cudaPackages.cuda_memcheck
- cudaPackages.cuda_nsight
- cudaPackages.cuda_nvcc
- cudaPackages.cuda_nvdisasm
- cudaPackages.cuda_nvml_dev
- cudaPackages.cuda_nvprof
- cudaPackages.cuda_nvprune
- cudaPackages.cuda_nvrtc
- cudaPackages.cuda_nvtx
- cudaPackages.cuda_nvvp
- cudaPackages.cuda_sanitizer_api
- cudatoolkit (cudaPackages.cudatoolkit ,cudatoolkit_11)
- cudaPackages.cudnn (cudaPackages.cudnn_8_4_0)
- cudaPackages.cudnn_8_3_2
- cudaPackages.cutensor
- cudaPackages.fabricmanager
- cudaPackages.libcublas
- cudaPackages.libcufft
- cudaPackages.libcufile
- cudaPackages.libcurand
- cudaPackages.libcusolver
- cudaPackages.libcusparse
- cudaPackages.libnpp
- cudaPackages.libnvidia_nscq
- cudaPackages.libnvjpeg
- cudaPackages.nccl
- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages.nvidia_fs
- forge
- gpu-burn
- gromacsCudaMpi
- gwe
- katagoWithCuda
- librealsenseWithCuda
- magma
- nvtop
- nvtop-nvidia
- python310Packages.TheanoWithCuda
- python310Packages.pycuda
- python310Packages.pynvml
- python310Packages.tensorflowWithCuda
- python310Packages.torchWithCuda
- python39Packages.TheanoWithCuda
- python39Packages.pycuda
- python39Packages.pynvml
- python39Packages.tensorflowWithCuda
- python39Packages.torchWithCuda
- xgboostWithCuda
- xpraWithNvenc
