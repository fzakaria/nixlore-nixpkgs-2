From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Tue, 13 Jul 2021 16:41:53 +0000
Message-ID: <129904.rc668936835@nixpkgs.nixlore.dev>
In-Reply-To: <129904.rc667533418@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.rc667533418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r668936835
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idutils/default.nix b/pkgs/tools/misc/idutils/default.nix
> @@ -1,27 +1,31 @@
> [...]
>    src = fetchurl {
> -    url = "mirror://gnu/idutils/${name}.tar.xz";
> +    url = "mirror://gnu/idutils/${pname}-${version}.tar.xz";
>      sha256 = "1hmai3422iaqnp34kkzxdnywl7n7pvlxp11vrw66ybxn9wxg90c1";
>    };
>  
>    preConfigure =
>      ''

Fixed
