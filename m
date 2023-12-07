From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 07:13:17 +0000
Message-ID: <258614.rc1418483317@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418483317
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/openmp/default.nix b/pkgs/development/compilers/llvm/17/openmp/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    cp -r ${monorepoSrc}/cmake "$out"
> +    cp -r ${monorepoSrc}/${pname} "$out"
> +  '';
> +
> +  sourceRoot = "${src.name}/${pname}";
> +
> +  patches = [
> +    ./fix-find-tool.patch

Oops, the patch doesn't apply cleanly on 17.0.2, needs rebase.
