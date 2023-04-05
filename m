From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 05 Apr 2023 19:34:34 +0000
Message-ID: <224848.rc1158934426@nixpkgs.nixlore.dev>
In-Reply-To: <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev> <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#discussion_r1158934426
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
> @@ -0,0 +1,46 @@
> [...]
> +  cmakeFlags = [
> +    "-DCUDA_TOOLKIT_ROOT_DIR=${cudatoolkit}"
> +    "-DLIBCUDA_LIBRARY_DIR=${libcudaDir}"
> +    "-DCUDA_LIB=${libcudaDir}/libcuda.so"
> +    "-DCUDA_CUDA_LIBRARY=${libcudaDir}/libcuda.so"
> +    "-DCUDA_CUDART_LIBRARY=${cuda_cudart}/lib/libcudart.so"
> +    "-DLIBNVRTC_LIBRARY_DIR=${cudatoolkit}/lib"
> +    "-DCUDA_NVRTC_LIB=${cudatoolkit}/lib/libnvrtc.so" # or from cuda_nvrtc?

Probably can be deleted
