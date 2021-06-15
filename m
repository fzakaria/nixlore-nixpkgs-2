From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GAViewer
Date: Tue, 15 Jun 2021 00:21:00 +0000
Message-ID: <126395.rc651360589@nixpkgs.nixlore.dev>
In-Reply-To: <126395.patch.37c7f67e5598@nixpkgs.nixlore.dev>
References: <126395@nixpkgs.nixlore.dev> <126395.patch.37c7f67e5598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126395#discussion_r651360589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gaviewer/default.nix b/pkgs/applications/science/math/gaviewer/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, fetchurl, pkgconfig, antlr, fltk13, libpng12, libGL, libGLU, addOpenGLRunpath }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gaviewer";
> +  version = "0.86";
> +
> +  meta = with lib; {

Please move meta to the end of the file.
