From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Mon, 28 Aug 2023 20:40:15 +0000
Message-ID: <240498.c1696380954@nixpkgs.nixlore.dev>
In-Reply-To: <240498@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#issuecomment-1696380954
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 240498 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- cudaPackages.nvidia_driver
- cudaPackages.nvidia_driver.bin
- cudaPackages.nvidia_driver.lib
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- truecrack-cuda
- tts
- tts.dist

  22 packages failed to build:

- caffeWithCuda
- caffeWithCuda.bin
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
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- python311Packages.torchWithRocm
- python311Packages.torchWithRocm.dev
- python311Packages.torchWithRocm.dist
- python311Packages.torchWithRocm.lib

  142 packages built:

- colmapWithCuda
- cudaPackages.cuda-samples
- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample ,cudaPackages.cuda_cupti.static)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_demo_suite
- cudaPackages.cuda_documentation
- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.cuda_memcheck (cudaPackages.cuda_memcheck.bin)
- cudaPackages.cuda_nsight (cudaPackages.cuda_nsight.bin)
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprof (cudaPackages.cuda_nvprof.bin ,cudaPackages.cuda_nvprof.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_nvvp (cudaPackages.cuda_nvvp.bin)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudatoolkit (cudaPackages.cudatoolkit ,cudatoolkit_11)
- cudatoolkit.doc (cudaPackages.cudatoolkit.doc ,cudatoolkit_11.doc)
- cudatoolkit.lib (cudaPackages.cudatoolkit.lib ,cudatoolkit_11.lib)
- cudaPackages.cudnn (cudaPackages.cudnn.dev ,cudaPackages.cudnn.lib ,cudaPackages.cudnn.static ,cudaPackages.cudnn_8_9 ,cudaPackages.cudnn_8_9.dev ,cudaPackages.cudnn_8_9.lib ,cudaPackages.cudnn_8_9.static)
- cudaPackages.cudnn_8_6 (cudaPackages.cudnn_8_6.dev ,cudaPackages.cudnn_8_6.lib ,cudaPackages.cudnn_8_6.static)
- cudaPackages.cudnn_8_7 (cudaPackages.cudnn_8_7.dev ,cudaPackages.cudnn_8_7.lib ,cudaPackages.cudnn_8_7.static)
- cudaPackages.cudnn_8_8 (cudaPackages.cudnn_8_8.dev ,cudaPackages.cudnn_8_8.lib ,cudaPackages.cudnn_8_8.static)
- cudaPackages.cutensor
- cudaPackages.cutensor.dev
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.lib)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.nccl
- cudaPackages.nccl-tests
- cudaPackages.nccl.dev
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin)
- cudaPackages.nvidia_fs
- cudaPackages.saxpy
- cudaPackages.setupCudaHook
- dcgm
- faissWithCuda
- faissWithCuda.demos
- forge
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
- magma-cuda-static
- magma_2_6_2
- nvidia-thrust-cuda
- nvtop
- nvtop-nvidia
- prometheus-dcgm-exporter
- python310Packages.bentoml
- python310Packages.bentoml.dist
- python310Packages.bitsandbytes
- python310Packages.bitsandbytes.dist
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.encodec
- python310Packages.encodec.dist
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.openai-triton
- python310Packages.openai-triton-bin
- python310Packages.openai-triton-bin.dist
- python310Packages.openai-triton.dist
- python310Packages.pycuda
- python310Packages.pycuda.dist
- python310Packages.pynvml
- python310Packages.pynvml.dist
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python310Packages.tiny-cuda-nn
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
- python311Packages.bentoml
- python311Packages.bentoml.dist
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.openai-triton
- python311Packages.openai-triton-bin
- python311Packages.openai-triton-bin.dist
- python311Packages.openai-triton.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tiny-cuda-nn
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python311Packages.torchvision-bin
- python311Packages.torchvision-bin.dist
- python311Packages.trainer
- python311Packages.trainer.dist
- tiny-cuda-nn
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist
