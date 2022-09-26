From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overgrowth: init
Date: Mon, 26 Sep 2022 12:32:32 +0000
Message-ID: <170874.rc979973957@nixpkgs.nixlore.dev>
In-Reply-To: <170874.rc979750479@nixpkgs.nixlore.dev>
References: <170874@nixpkgs.nixlore.dev> <170874.rc979750479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170874#discussion_r979973957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/overgrowth/default.nix b/pkgs/games/overgrowth/default.nix
> @@ -0,0 +1,55 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, makeDesktopItem
> +, libGL, libGLU, SDL2, SDL2_net, gtk2, glib, bzip2
> +, openal, libogg, libvorbis, libjpeg, freetype
> +, overgrowth-data ? "" }:

I don't think there is a better way, so we should add a short comment.

What happens if that data is not supplied and we pass ``-DAUX_DATA=`` to cmake?
