From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Mon, 03 Apr 2023 22:45:09 +0000
Message-ID: <222273.rc1156518804@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1156518804
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,242 @@
> [...]
> +
> +    # Note for future:
> +    # These *probably* should go in depsTargetTarget
> +    # ...but we cannot test cross right now anyway
> +    # because we only support cudaPackages on x86_64-linux atm
> +    llvm
> +    llvmPackages.mlir
> +    lit

nit: alphabetize
