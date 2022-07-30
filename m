From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Sat, 30 Jul 2022 16:04:29 +0000
Message-ID: <176839.rc933852799@nixpkgs.nixlore.dev>
In-Reply-To: <176839.rc933522738@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.rc933522738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r933852799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fxload/default.nix b/pkgs/os-specific/linux/fxload/default.nix
> @@ -2,21 +2,13 @@
> [...]
>    pname = "fxload";
> -  version = "2002.04.11";
> +  version = "unstable-2013-01-03";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/linux-hotplug/fxload-${lib.replaceStrings ["."] ["_"] version}.tar.gz";
> -    sha256 = "1hql93bp3dxrv1p67nc63xsbqwljyynm997ysldrc3n9ifi6s48m";
> +    url = "mirror://sourceforge/fx3load/fx3load.tgz";

Even more a reason. The URL is not versioned and it could be removed in the future if it is pretty dead.
