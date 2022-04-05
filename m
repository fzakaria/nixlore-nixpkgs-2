From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 19:23:34 +0000
Message-ID: <167016.rc843182400@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843182400
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -0,0 +1,34 @@
> +# CUDA {#cuda}
> +
> +CUDA-only packages are stored in the `cudaPackages` packages set. This set
> +includes the `cudatoolkit`, portions of the toolkit in separate derivations,
> +`cudnn`, `cutensor` and `nccl`.
> +
> +A package set is available for each CUDA version, so for example
> +`cudaPackages_10_6`. Within each set is a matching version of the above listed

```suggestion
`cudaPackages_11_6`. Within each set is a matching version of the above listed
```
There is no CUDA 10.6 AFAIK
