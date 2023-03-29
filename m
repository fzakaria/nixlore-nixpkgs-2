From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Wed, 29 Mar 2023 02:21:47 +0000
Message-ID: <223664.c1487854849@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1487854849
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 223664 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages failed to build:

- caffeWithCuda
- caffeWithCuda.bin
- cudaPackages.nvidia_driver
- cudaPackages.tensorrt
- cudaPackages.tensorrt.dev
- mathematica-cuda
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.tensorrt
- python310Packages.tensorrt.dist
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python310Packages.tiny-cuda-nn
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- truecrack-cuda

  94 packages built:

- colmapWithCuda
- cudaPackages.backendStdenv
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
- cudaPackages.cudatoolkit
- cudaPackages.cudatoolkit.doc
- cudaPackages.cudatoolkit.lib
- cudaPackages.cudnn
- cudaPackages.cudnn_8_4_1
- cudaPackages.cudnn_8_5_0
- cudaPackages.cudnn_8_6_0
- cudaPackages.cudnn_8_7_0
- cudaPackages.cutensor
- cudaPackages.cutensor.dev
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
- forge
- gcc11Stdenv
- gpu-burn
- gpu-screen-recorder
- gpu-screen-recorder-gtk
- gromacsCudaMpi
- gwe
- hip-nvidia
- hip-nvidia.doc
- katagoWithCuda
- librealsenseWithCuda
- librealsenseWithCuda.dev
- magma (magma-cuda ,magma_2_7_1)
- magma_2_6_2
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
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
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
- tiny-cuda-nn
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist
