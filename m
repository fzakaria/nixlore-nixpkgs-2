From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Fri, 29 Jul 2022 18:28:22 +0000
Message-ID: <176839.rc933525166@nixpkgs.nixlore.dev>
In-Reply-To: <176839.rc933522738@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.rc933522738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r933525166
X-GitHub-Login: winterqt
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

Why? Since it hasn't been updated since 2013? We were using SF for code that hasn't been updated since 2002...
