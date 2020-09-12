From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: enable macOS build and add features
Date: Sat, 12 Sep 2020 19:15:41 +0000
Message-ID: <97661.rc487439600@nixpkgs.nixlore.dev>
In-Reply-To: <97661.rc486438502@nixpkgs.nixlore.dev>
References: <97661@nixpkgs.nixlore.dev> <97661.rc486438502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97661#discussion_r487439600
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade/default.nix b/pkgs/development/libraries/opencascade/default.nix
> @@ -1,6 +1,13 @@
>  { stdenv, fetchFromGitHub, fetchpatch, libGL, libGLU, libXmu, cmake, ninja,
> -  pkgconfig, fontconfig, freetype, expat, freeimage, vtk }:
> +  pkgconfig, fontconfig, freetype, expat, freeimage, vtk
>  
> +, withGl2ps ? false, gl2ps

I think it makes sense to drop the options altogether.
