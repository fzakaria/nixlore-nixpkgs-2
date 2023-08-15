From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: update meta.description and meta.homepage
Date: Tue, 15 Aug 2023 02:25:13 +0000
Message-ID: <249227.rc1294126898@nixpkgs.nixlore.dev>
In-Reply-To: <249227.patch.30a96d031a67@nixpkgs.nixlore.dev>
References: <249227@nixpkgs.nixlore.dev> <249227.patch.30a96d031a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249227#discussion_r1294126898
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
> @@ -21,10 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    description = "C++ port of the Java Topology Suite (JTS)";
> -    homepage = "https://trac.osgeo.org/geos";
> +    description = "C/C++ library for computational geometry with a focus on algorithms used in geographic information systems (GIS) software";
> +    homepage = "https://libgeos.org";
>      license = licenses.lgpl21Only;
>      maintainers = teams.geospatial.members;
>      pkgConfigModules = [ "geos" ];
> +    mainProgram = "geosop";

Squash the commits, and use `geos: update meta attrs` as title.
