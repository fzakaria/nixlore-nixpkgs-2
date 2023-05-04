From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: move to aliases.nix
Date: Thu, 04 May 2023 19:32:23 +0000
Message-ID: <229852.rc1185436404@nixpkgs.nixlore.dev>
In-Reply-To: <229852.rc1185280337@nixpkgs.nixlore.dev>
References: <229852@nixpkgs.nixlore.dev> <229852.rc1185280337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229852#discussion_r1185436404
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14540,7 +14540,7 @@ with pkgs;
>    clang_16 = llvmPackages_16.clang;
>  
>    clang-tools = callPackage ../development/tools/clang-tools {
> -    llvmPackages = llvmPackages_latest;
> +    llvmPackages = llvmPackages_14;

I think people probably want a recent clang for clangd, clang-tidy, etc.  I'd rather bump this to 16.
