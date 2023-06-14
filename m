From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: 11.3.0 -> 11.4.0
Date: Wed, 14 Jun 2023 05:10:13 +0000
Message-ID: <235728.c1590479799@nixpkgs.nixlore.dev>
In-Reply-To: <235728@nixpkgs.nixlore.dev>
References: <235728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235728#issuecomment-1590479799
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 235728` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- cudaPackages.nvidia_driver
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- sgx-psw
- sgx-sdk
- sgx-ssl
- truecrack-cuda

  16 packages failed to build:

- cudaPackages.tensorrt (cudaPackages.tensorrt_8_5_3)
- cudaPackages.tensorrt.dev (cudaPackages.tensorrt_8_5_3.dev)
- cudaPackages.tensorrt_8_5_1
- cudaPackages.tensorrt_8_5_1.dev
- cudaPackages.tensorrt_8_5_2
- cudaPackages.tensorrt_8_5_2.dev
- cudaPackages.tensorrt_8_6_0
- cudaPackages.tensorrt_8_6_0.dev
- katagoTensorRT
- mathematica-cuda
- python310Packages.tensorrt
- python310Packages.tensorrt.dist
- python310Packages.tiny-cuda-nn
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- tiny-cuda-nn

  143 packages built:

- colmapWithCuda
- coreboot-toolchain.aarch64
- coreboot-toolchain.arm
- coreboot-toolchain.i386
- coreboot-toolchain.nds32le
- coreboot-toolchain.ppc64
- coreboot-toolchain.riscv
- coreboot-toolchain.x64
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
- cudatoolkit (cudaPackages.cudatoolkit ,cudatoolkit_11)
- cudatoolkit.doc (cudaPackages.cudatoolkit.doc ,cudatoolkit_11.doc)
- cudatoolkit.lib (cudaPackages.cudatoolkit.lib ,cudatoolkit_11.lib)
- cudaPackages.cudnn (cudaPackages.cudnn_8_9)
- cudaPackages.cudnn_8_4
- cudaPackages.cudnn_8_5
- cudaPackages.cudnn_8_6
- cudaPackages.cudnn_8_7
- cudaPackages.cudnn_8_8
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
- dmd
- driversi686Linux.amdvlk
- faissWithCuda
- faissWithCuda.demos
- forge
- gcc11
- gcc11.info
- gcc11.man
- gcc11Stdenv
- gfortran11
- gfortran11.info
- gfortran11.man
- gnat11
- gnat11.info
- gnat11.man
- gpu-burn
- gromacsCudaMpi
- gwe
- hip-nvidia
- hip-nvidia.doc
- katagoWithCuda
- librealsenseWithCuda
- librealsenseWithCuda.dev
- magma (magma-cuda ,magma_2_7_1)
- magma_2_6_2
- manaplus
- nvidia-thrust-cuda
- nvtop
- nvtop-nvidia
- openmm
- python310Packages.bitsandbytes
- python310Packages.bitsandbytes.dist
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.openai-triton
- python310Packages.openai-triton-bin
- python310Packages.openai-triton-bin.dist
- python310Packages.openai-triton.dist
- python310Packages.openmm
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
- python310Packages.torchWithRocm
- python310Packages.torchWithRocm.dev
- python310Packages.torchWithRocm.dist
- python310Packages.torchWithRocm.lib
- python310Packages.torchaudio-bin
- python310Packages.torchaudio-bin.dist
- python310Packages.torchvision-bin
- python310Packages.torchvision-bin.dist
- python310Packages.trainer
- python310Packages.trainer.dist
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.openai-triton
- python311Packages.openai-triton-bin
- python311Packages.openai-triton-bin.dist
- python311Packages.openai-triton.dist
- python311Packages.openmm
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python311Packages.torchvision-bin
- python311Packages.torchvision-bin.dist
- tts
- tts.dist
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist
