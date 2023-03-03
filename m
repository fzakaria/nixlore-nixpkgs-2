From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 18:04:01 +0000
Message-ID: <218265.c1453901806@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1453901806
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218265 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  33 packages failed to build:

- cudaPackages.nvidia_driver
- cudaPackages.tensorrt (cudaPackages.tensorrt_8_4_0)
- cudaPackages.tensorrt.dev (cudaPackages.tensorrt_8_4_0.dev)
- mathematica-cuda
- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.distrax
- python310Packages.distrax.dist
- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.elegy
- python310Packages.elegy.dist
- python310Packages.mask-rcnn
- python310Packages.mask-rcnn.dist
- python310Packages.optuna
- python310Packages.optuna.dist
- python310Packages.pot
- python310Packages.pot.dist
- python310Packages.rl-coach
- python310Packages.rl-coach.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python310Packages.scikit-tda
- python310Packages.scikit-tda.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- python310Packages.tensorrt
- python310Packages.tensorrt.dist
- python310Packages.treex
- python310Packages.treex.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- truecrack-cuda

  142 packages built:

- caffeWithCuda
- caffeWithCuda.bin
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
- cudatoolkit (cudaPackages.cudatoolkit ,cudatoolkit_11)
- cudatoolkit.doc (cudaPackages.cudatoolkit.doc ,cudatoolkit_11.doc)
- cudatoolkit.lib (cudaPackages.cudatoolkit.lib ,cudatoolkit_11.lib)
- cudaPackages.cudnn (cudaPackages.cudnn_8_8_0)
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
- gpt2tc
- gpu-burn
- gpu-screen-recorder
- gpu-screen-recorder-gtk
- gromacsCudaMpi
- gwe
- haskellPackages.tensorflow
- haskellPackages.tensorflow-core-ops
- haskellPackages.tensorflow-core-ops.doc
- haskellPackages.tensorflow-logging
- haskellPackages.tensorflow-logging.doc
- haskellPackages.tensorflow-ops
- haskellPackages.tensorflow-ops.doc
- haskellPackages.tensorflow.doc
- hip-nvidia
- hip-nvidia.doc
- katagoWithCuda
- librealsenseWithCuda
- librealsenseWithCuda.dev
- libtensorflow (libtensorflow.python)
- magma (magma-cuda ,magma_2_7_1)
- magma-hip
- magma_2_6_2
- nvtop
- nvtop-nvidia
- python310Packages.TheanoWithCuda
- python310Packages.TheanoWithCuda.dist
- python310Packages.baselines
- python310Packages.baselines.dist
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.edward
- python310Packages.edward.dist
- python310Packages.flax
- python310Packages.flax.dist
- python310Packages.gpt-2-simple
- python310Packages.gpt-2-simple.dist
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.n3fit
- python310Packages.n3fit.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.pycuda
- python310Packages.pycuda.dist
- python310Packages.pymanopt
- python310Packages.pymanopt.dist
- python310Packages.pynvml
- python310Packages.pynvml.dist
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow.dist (python310Packages.tensorflow-build.dist ,python310Packages.tensorflowWithoutCuda.dist)
- python310Packages.tensorflow-probability
- python310Packages.tensorflow-probability.dist
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python310Packages.tflearn
- python310Packages.tflearn.dist
- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python310Packages.torchWithRocm
- python310Packages.torchWithRocm.dev
- python310Packages.torchWithRocm.dist
- python310Packages.torchWithRocm.lib
- python310Packages.trfl
- python310Packages.trfl.dist
- python310Packages.umap-learn
- python310Packages.umap-learn.dist
- python310Packages.vqgan-jax
- python310Packages.vqgan-jax.dist
- python311Packages.TheanoWithCuda
- python311Packages.TheanoWithCuda.dist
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
- tests.pkg-config.defaultPkgConfigPackages.tensorflow
- tts
- tts.dist
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist
