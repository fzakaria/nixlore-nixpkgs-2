From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix #220357; use -Xfatbin=-compress-all; prune default cudaCapabilities
Date: Mon, 13 Mar 2023 21:00:31 +0000
Message-ID: <220402.c1466949500@nixpkgs.nixlore.dev>
In-Reply-To: <220402@nixpkgs.nixlore.dev>
References: <220402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220402#issuecomment-1466949500
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 220402` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- python310Packages.caffeWithCuda
- python310Packages.distrax
- python310Packages.mask-rcnn
- python310Packages.optuna
- python310Packages.rl-coach
- python310Packages.rlax
- truecrack-cuda

  31 packages failed to build:

- cudaPackages.tensorrt (cudaPackages.tensorrt_8_4_0)
- gpt2tc
- haskellPackages.tensorflow
- haskellPackages.tensorflow-core-ops
- haskellPackages.tensorflow-logging
- haskellPackages.tensorflow-ops
- libtensorflow
- mathematica-cuda
- python310Packages.baselines
- python310Packages.dalle-mini
- python310Packages.dm-sonnet
- python310Packages.edward
- python310Packages.elegy
- python310Packages.flax
- python310Packages.gpt-2-simple
- python310Packages.n3fit
- python310Packages.pot
- python310Packages.pymanopt
- python310Packages.scikit-tda
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-probability
- python310Packages.tensorrt
- python310Packages.tflearn
- python310Packages.treex
- python310Packages.trfl
- python310Packages.umap-learn
- python310Packages.vqgan-jax
- python311Packages.tensorrt
- tests.pkg-config.defaultPkgConfigPackages.tensorflow
- tts

  36 packages built:

- caffeWithCuda
- colmapWithCuda
- cudaPackages.cuda_nvcc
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
- magma (magma-cuda ,magma_2_7_1)
- magma_2_6_2
- nvtop
- nvtop-nvidia
- python310Packages.TheanoWithCuda
- python310Packages.cupy
- python310Packages.jaxlibWithCuda
- python310Packages.numbaWithCuda
- python310Packages.pycuda
- python310Packages.pynvml
- python310Packages.pyrealsense2WithCuda
- python310Packages.tensorflowWithCuda
- python310Packages.torchWithCuda
- python311Packages.TheanoWithCuda
- python311Packages.cupy
- python311Packages.jaxlibWithCuda
- python311Packages.pycuda
- python311Packages.pynvml
- python311Packages.pyrealsense2WithCuda
- xgboostWithCuda
- xpraWithNvenc
