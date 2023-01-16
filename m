From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 12:50:19 +0000
Message-ID: <206995.rc1071205886@nixpkgs.nixlore.dev>
In-Reply-To: <206995.patch.e539c148f39d@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.patch.e539c148f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071205886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -29,7 +29,16 @@
> [...]
> +
> +  # ROCm dependencies
> +  rocmSupport ? false,
> +  gpuTargets ? [ ],
> +  openmp, rocm-core, hip, rccl ,miopen ,miopengemm, rocrand, rocblas,
> +  rocfft, rocsparse, hipsparse, rocthrust, rocprim, hipcub, roctracer,
> +  rocsolver, hipfft, hipsolver, hipblas, rocminfo, rocm-thunk, rocm-comgr,
> +  rocm-device-libs, rocm-runtime, rocm-opencl-runtime, hipify

```suggestion
  openmp, rocm-core, hip, rccl ,miopen, miopengemm, rocrand, rocblas,
  rocfft, rocsparse, hipsparse, rocthrust, rocprim, hipcub, roctracer,
  rocsolver, hipfft, hipsolver, hipblas, rocminfo, rocm-thunk, rocm-comgr,
  rocm-device-libs, rocm-runtime, rocm-opencl-runtime, hipify
```
