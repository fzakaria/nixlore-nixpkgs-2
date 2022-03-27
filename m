From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: 8.10 -> 8.20, unstable-2021-05-05 -> 2022-03-14, cleanup, add myself as maintainer
Date: Sun, 27 Mar 2022 15:57:21 +0000
Message-ID: <165846.rc835927893@nixpkgs.nixlore.dev>
In-Reply-To: <165846.patch.687834f44d67@nixpkgs.nixlore.dev>
References: <165846@nixpkgs.nixlore.dev> <165846.patch.687834f44d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165846#discussion_r835927893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -1,56 +1,30 @@
> [...]
> -    }
> -    else fetchurl {
> -      url = "ftp://ftp.infradead.org/pub/openconnect/${pname}-${version}.tar.gz";
> -      sha256 = "1cdsx4nsrwawbsisfkldfc9i4qn60g03vxb13nzppr2br9p4rrih";
> +      rev = "a27a46f1362978db9723c8730f2533516b4b31b1";
> +      sha256 = "sha256-Kz98GHCyEcx7vUF+AXMLR7886+iKGKNwx1iRaYcH8ps=";
>      };
> +    useAutoreconfHook = true;

I don't think there is harm in always running autoreconf.
