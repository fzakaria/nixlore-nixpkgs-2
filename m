From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Sat, 22 May 2021 13:37:55 +0000
Message-ID: <122665.rc637405166@nixpkgs.nixlore.dev>
In-Reply-To: <122665.rc631226293@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev> <122665.rc631226293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#discussion_r637405166
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,61 +1,65 @@
> [...]
> +, llvmPackages, ncurses, cmake, libxml2
>  }:
>  
>  let
> -  luajitArchive = "LuaJIT-2.0.5.tar.gz";
> +  luajitRev = "9143e86498436892cb4316550be4d45b68a61224";
> +  luajitArchive = "LuaJIT-${luajitRev}.tar.gz";
>    luajitSrc = fetchurl {

AFAIK the `/archive/` links from GitHub can't be well used with plain `fetchurl` because of not having a longterm stable hash.
