From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 02:03:40 +0000
Message-ID: <170528.rc859310955@nixpkgs.nixlore.dev>
In-Reply-To: <170528.rc859307652@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.rc859307652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859310955
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -66,11 +67,14 @@ let
> [...]
>        swig
> +      which # for scripts/dtc-version.sh
>      ];
>      depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
>      hardeningDisable = [ "all" ];
>  
> +    enableParallelBuilding = true;

I build everything we have, and it all worked.
