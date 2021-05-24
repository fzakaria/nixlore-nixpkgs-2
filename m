From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Mon, 24 May 2021 23:01:25 +0000
Message-ID: <124299.rc638343850@nixpkgs.nixlore.dev>
In-Reply-To: <124299.patch.187b6cd41f4d@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev> <124299.patch.187b6cd41f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#discussion_r638343850
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0z9a39243fv37mansbbjq5mmxpnhr7xzn8pv92fr7dkdb3psz5hf";
>    };
>  
> -  buildInputs = [ libxml2 postgresql geos proj gdal json_c protobufc ]
> +  buildInputs = [ libxml2 postgresql geos proj7 gdal json_c protobufc ]

Same problem as for GPlates.
