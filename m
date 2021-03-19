From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumo: init at 1.8.0
Date: Fri, 19 Mar 2021 18:44:14 +0000
Message-ID: <116849.rc597902869@nixpkgs.nixlore.dev>
In-Reply-To: <116849.patch.157eedbe30f5@nixpkgs.nixlore.dev>
References: <116849@nixpkgs.nixlore.dev> <116849.patch.157eedbe30f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116849#discussion_r597902869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/networking/sumo/default.nix b/pkgs/applications/science/networking/sumo/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  git, gl2ps, gpp , gtest, jdk, libGL, libGLU, libX11, libjpeg,
> +  libpng, libtiff, openscenegraph , proj, python3, python37Packages,
> +  stdenv, swig, xercesc, xorg, zlib }:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "sumo";
> +  version = "1_8_0";

```suggestion
stdenv.mkDerivation rec {
  pname = "sumo";
  version = "1.8.0";
```
