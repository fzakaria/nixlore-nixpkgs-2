From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sat, 15 May 2021 09:51:40 +0000
Message-ID: <121546.rc632924238@nixpkgs.nixlore.dev>
In-Reply-To: <121546.rc632890621@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.rc632890621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r632924238
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,87 @@
> [...]
> -  version = "2.5.7.27050-0";
> +{ lib, stdenv, fetchFromGitHub, libedit, automake, autoconf, libtool, zlib, unzip, libtommath, libtomcrypt, icu, superServer ? false }:
> +
> +let base = {
>    pname = "firebird";
>  
> -  # enableParallelBuilding = false; build fails
> +  src = {

Thanks for suggestion. I failed to understand why ('src' object) needs to be inlined. Seems unconventional. For now I will leave it is. Or maybe I did not understand what you meant (more likely).
