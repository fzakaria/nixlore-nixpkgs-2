From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Thu, 31 Mar 2022 11:22:21 +0000
Message-ID: <166504.rc839493852@nixpkgs.nixlore.dev>
In-Reply-To: <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
References: <166504@nixpkgs.nixlore.dev> <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166504#discussion_r839493852
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/extremetuxracer/default.nix b/pkgs/games/extremetuxracer/default.nix
> @@ -13,11 +13,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
>      libGLU libGL libX11 xorgproto tcl freeglut freetype
>      sfml libXi
>      libXmu libXext libXt libSM libICE
> -    libpng pkg-config gettext intltool
> +    libpng gettext intltool

`gettext intltool`
