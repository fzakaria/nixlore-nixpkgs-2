From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Mon, 28 Nov 2022 07:17:03 +0000
Message-ID: <201485.rc1033193089@nixpkgs.nixlore.dev>
In-Reply-To: <201485.rc1032929257@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev> <201485.rc1032929257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#discussion_r1033193089
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/clang/default.nix b/pkgs/development/compilers/llvm/14/clang/default.nix
> @@ -1,6 +1,14 @@
> [...]
> +, monorepoSrc
> +, runCommand
> +, substituteAll
> +, cmake
> +, libxml2
> +, libllvm
> +, version
> +, python3

Yes, this was added by accident. Auto-formatted file + `git commit -am ...`.
