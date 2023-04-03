From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Mon, 03 Apr 2023 22:22:05 +0000
Message-ID: <222273.rc1156506569@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1156506569
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,242 @@
> [...]
> +
> +  # CMake is run by setup.py instead
> +  dontUseCmakeConfigure = true;
> +  cmakeFlags = [
> +    "-DMLIR_DIR=${llvmPackages.mlir}/lib/cmake/mlir"
> +
> +    # TODO: Probably redundant
> +    "-DLLVM_BUILD_LLVM_DYLIB=ON"

what's the status on this? looks like it was intended to be removed before merging?
