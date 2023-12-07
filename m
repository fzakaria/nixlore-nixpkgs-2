From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 20:09:12 +0000
Message-ID: <258614.rc1419550440@nixpkgs.nixlore.dev>
In-Reply-To: <258614.rc1418483317@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.rc1418483317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1419550440
X-GitHub-Login: RossComputerGuy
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

It doesn't? I rebased it using the 17.0.2 source code (b2417f51dbbd7435eb3aaf203de24de6754da50e).
