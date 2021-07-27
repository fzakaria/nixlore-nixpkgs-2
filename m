From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/{X11/video/virtualization} replace name with pname&version
Date: Tue, 27 Jul 2021 14:26:30 +0000
Message-ID: <131688.rc677504208@nixpkgs.nixlore.dev>
In-Reply-To: <131688.rc677497375@nixpkgs.nixlore.dev>
References: <131688@nixpkgs.nixlore.dev> <131688.rc677497375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131688#discussion_r677504208
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/keynav/default.nix b/pkgs/tools/X11/keynav/default.nix
> @@ -1,9 +1,10 @@
>  { lib, stdenv, fetchFromGitHub, pkg-config, libX11, xorgproto, libXtst, libXi, libXext
>  , libXinerama, libXrandr, glib, cairo, xdotool }:
>  
> -let release = "20180821"; in
> -stdenv.mkDerivation {
> -  name = "keynav-0.${release}.0";
> +stdenv.mkDerivation rec{

Still missing the whitespace and the rec is still there.
