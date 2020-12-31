From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring: refactor
Date: Thu, 31 Dec 2020 18:50:40 +0000
Message-ID: <108062.rc550643187@nixpkgs.nixlore.dev>
In-Reply-To: <108062.rc550633835@nixpkgs.nixlore.dev>
References: <108062@nixpkgs.nixlore.dev> <108062.rc550633835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108062#discussion_r550643187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
> @@ -40,14 +40,13 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ cmake makeWrapper docbook_xsl docbook_xsl_ns asciidoc ];
> +  buildInputs = [ lzma boost libdevil zlib p7zip openal libvorbis freetype SDL2
> +    xorg.libX11 xorg.libXcursor libGLU libGL glew curl
> +    systemd libunwind which minizip ]
>      ++ stdenv.lib.optional withAI jdk
>      ++ stdenv.lib.optional withAI python;
>  
> -  enableParallelBuilding = true;

This is set by cmake.
