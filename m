From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] binutils: 2.35.1 -> 2.37
Date: Fri, 20 Aug 2021 01:14:17 +0000
Message-ID: <134916.rc692589354@nixpkgs.nixlore.dev>
In-Reply-To: <134916@nixpkgs.nixlore.dev>
References: <134916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134916#discussion_r692589354
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -48,11 +49,6 @@ stdenv.mkDerivation {
>      # Make binutils output deterministic by default.
>      ./deterministic.patch
>  
> -    # Help bfd choose between elf32-littlearm, elf32-littlearm-symbian, and
> -    # elf32-littlearm-vxworks in favor of the first.
> -    # https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-345472766
> -    ./disambiguate-arm-targets.patch
> -

I'm not certain that this patch is no longer needed. I inspected the source and it _seems_ like it isn't, but a second opinion would be good.
