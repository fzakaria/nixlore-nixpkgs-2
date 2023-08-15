From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: update meta.description and meta.homepage
Date: Tue, 15 Aug 2023 01:48:56 +0000
Message-ID: <249227.rc1294113340@nixpkgs.nixlore.dev>
In-Reply-To: <249227.rc1294097190@nixpkgs.nixlore.dev>
References: <249227@nixpkgs.nixlore.dev> <249227.rc1294097190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249227#discussion_r1294113340
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
> @@ -21,8 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
>  
>    meta = with lib; {
> -    description = "C++ port of the Java Topology Suite (JTS)";
> -    homepage = "https://trac.osgeo.org/geos";
> +    description = "C/C++ library for computational geometry with a focus on algorithms used in geographic information systems (GIS) software";
> +    homepage = "https://libgeos.org";

> geosop is a CLI (command-line interface) for GEOS.

It looks a good candidate if you ask me.

Well, `nix run` tries to run `meta.mainProgram`, and it can be useful for a smoke test. 
Even if it is not a main aspect of package, this is still nice to set.
