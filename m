From: "kmicklas" <kmicklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Mon, 24 May 2021 23:11:32 +0000
Message-ID: <124299.rc638347182@nixpkgs.nixlore.dev>
In-Reply-To: <124299.rc638336810@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev> <124299.rc638336810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#discussion_r638347182
X-GitHub-Login: kmicklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/gplates/default.nix b/pkgs/applications/science/misc/gplates/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [
> -    qt4 qwt6_qt4 libGLU libGL glew gdal cgal proj python2
> +    qt4 qwt6_qt4 libGLU libGL glew gdal cgal proj7 python2

That does seem like the safer option, if GPlates doesn't work with 8.
