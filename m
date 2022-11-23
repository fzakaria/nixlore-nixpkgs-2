From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocm-related: 5.3.1 -> 5.3.3 & misc changes
Date: Wed, 23 Nov 2022 15:10:44 +0000
Message-ID: <202373.r1191824379@nixpkgs.nixlore.dev>
In-Reply-To: <202373@nixpkgs.nixlore.dev>
References: <202373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202373#pullrequestreview-1191824379
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice!
I tried some OpenCL and ROCm examples and they worked fine.

I found a way to call the update script with pressing enter only a single time: `nix-shell maintainers/scripts/update.nix --argstr commit true --argstr keep-going true --arg predicate '(path: pkg: builtins.elem (pkg.pname or null) [ "clang-ocl" "composable_kernel" "hip" "hipcub" "hipsparse" "miopengemm" "rccl" "rocblas" "rocclr" "rocfft" "rocprim" "rocsparse" "rocthrust" "rocm-cmake" "rocm-comgr" "rocm-device-libs" "rocm-llvm" "rocm-opencl-runtime" "rocm-runtime" "rocm-smi" "rocm-thunk" "rocminfo" "tensile" ])'`

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
