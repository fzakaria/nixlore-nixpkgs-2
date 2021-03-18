From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 11 -> 12
Date: Thu, 18 Mar 2021 08:51:49 +0000
Message-ID: <116646.rc596658337@nixpkgs.nixlore.dev>
In-Reply-To: <116646@nixpkgs.nixlore.dev>
References: <116646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116646#discussion_r596658337
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
> @@ -0,0 +1,197 @@
> [...]
> +    llvm = callPackage ./llvm.nix { };
> +
> +    clang-unwrapped = callPackage ./clang {
> +      inherit (tools) lld;
> +      inherit clang-tools-extra_src;
> +    };
> +
> +    # disabled until recommonmark supports sphinx 3

We should revisit this.
