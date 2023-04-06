From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Thu, 06 Apr 2023 04:05:08 +0000
Message-ID: <224927.c1498461973@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1498461973
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 224927 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  55 packages failed to build:

- colmapWithCuda
- cudaPackages.cuda-samples
- cudaPackages.cudatoolkit
- cudaPackages.cudatoolkit.doc
- cudaPackages.cudatoolkit.lib
- cudaPackages.cutensor
- cudaPackages.cutensor.dev
- cudaPackages.nvidia_driver
- forge
- gpu-burn
- gromacsCudaMpi
- gwe
- hip-nvidia
- hip-nvidia.doc
- katagoWithCuda
- librealsenseWithCuda
- librealsenseWithCuda.dev
- mathematica-cuda
- nvtop
- nvtop-nvidia
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.pycuda
- python310Packages.pycuda.dist
- python310Packages.pynvml
- python310Packages.pynvml.dist
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python310Packages.tiny-cuda-nn
- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- truecrack-cuda
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

  44 packages built:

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
- cudaPackages.cuda_profiler_api
- cudaPackages.cuda_sanitizer_api
- cudaPackages.cudnn
- cudaPackages.cudnn_8_6_0
- cudaPackages.cudnn_8_7_0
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
- cudaPackages.nccl.dev
- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- cudaPackages.nvidia_fs
- faissWithCuda
- faissWithCuda.demos
- magma (magma-cuda ,magma_2_7_1)
- magma_2_6_2
- nvidia-thrust-cuda
- tiny-cuda-nn
