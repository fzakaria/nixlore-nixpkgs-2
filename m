From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 00:30:14 +0000
Message-ID: <206995.c1383302091@nixpkgs.nixlore.dev>
In-Reply-To: <206995@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#issuecomment-1383302091
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 206995` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- larynx-train
- llvmPackages_rocm.libc
- python310Packages.larynx-train
- python310Packages.qiskit
- python310Packages.qiskit-machine-learning

  20 packages failed to build:

- easyocr (python310Packages.easyocr)
- python310Packages.boxx
- python310Packages.bpycv
- python310Packages.dalle-mini
- python310Packages.elegy
- python310Packages.pymanopt
- python310Packages.pymc
- python310Packages.shap
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-transformers
- python310Packages.test-tube
- python310Packages.textacy
- python310Packages.torchinfo
- python310Packages.trainer
- python310Packages.treex
- python310Packages.wandb
- python310Packages.zcs
- rocgdb
- tts

  100 packages built:

- aitrack
- blaze
- blender-hip
- clang-ocl
- composable_kernel
- hip (hip-amd)
- hip-common
- hip-nvidia
- hipblas
- hipcc
- hipcub
- hipfft
- hipfort
- hipify
- hipsolver
- hipsparse
- llvmPackages_rocm.bintools
- llvmPackages_rocm.bintools-unwrapped
- llvmPackages_rocm.clang
- llvmPackages_rocm.clang-tools-extra
- llvmPackages_rocm.clang-unwrapped
- llvmPackages_rocm.compiler-rt
- llvmPackages_rocm.flang
- llvmPackages_rocm.libclc
- llvmPackages_rocm.libcxx
- llvmPackages_rocm.libcxxabi
- llvmPackages_rocm.libunwind
- llvmPackages_rocm.lld
- llvmPackages_rocm.lldb
- llvmPackages_rocm.llvm
- llvmPackages_rocm.mlir
- llvmPackages_rocm.openmp
- llvmPackages_rocm.polly
- llvmPackages_rocm.pstl
- rocmClangStdenv (llvmPackages_rocm.rocmClangStdenv)
- magma (magma-cuda)
- magma-hip
- migraphx
- miopen (miopen-hip)
- miopen-opencl
- miopengemm
- oneDNN
- onnxruntime
- openai-whisper (python310Packages.openai-whisper)
- python310Packages.arviz
- python310Packages.clip
- python310Packages.deepwave
- python310Packages.ezyrb
- python310Packages.ffcv
- python310Packages.ignite
- python310Packages.invisible-watermark
- python310Packages.monai
- python310Packages.onnxruntime
- python310Packages.pydmd
- python310Packages.pyro-ppl
- python310Packages.pytorch-lightning
- python310Packages.pytorch-metric-learning
- python310Packages.pytorch-pfn-extras
- python310Packages.rising
- python310Packages.skorch
- python310Packages.skrl
- python310Packages.slicer
- python310Packages.stanza
- python310Packages.tensorboardx
- python310Packages.torch (python310Packages.torchWithoutCuda ,python310Packages.torchWithoutRocm)
- python310Packages.torch-tb-profiler
- python310Packages.torchWithCuda
- python310Packages.torchWithRocm
- python310Packages.torchgpipe
- python310Packages.torchmetrics
- python310Packages.torchvision
- python311Packages.onnxruntime
- rccl
- rdc
- rocalution
- rocblas
- rocclr
- rocdbgapi
- rocm-cmake
- rocm-comgr
- rocm-core
- rocm-device-libs
- rocm-opencl-icd
- rocm-opencl-runtime
- rocm-runtime
- rocm-smi
- rocm-thunk
- rocminfo
- rocmlir
- rocmlir-rock
- rocprim
- rocprofiler
- rocr-debug-agent
- rocrand
- rocsolver
- rocsparse
- rocthrust
- roctracer
- rocwmma
- tensile
