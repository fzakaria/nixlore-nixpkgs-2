From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Sat, 16 Jul 2022 21:19:27 +0000
Message-ID: <146039.rc922722319@nixpkgs.nixlore.dev>
In-Reply-To: <146039.rc922567783@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev> <146039.rc922567783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#discussion_r922722319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
> @@ -1,22 +1,41 @@
> [...]
> +, python3
> +, sqlite
> +, zlib
> +, catch2
> +, scons
> +
> +  # supply a postgresql package to enable the PostGIS input plugin
>  , postgresql ? null

also fine for me
