From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overgrowth: init
Date: Mon, 26 Sep 2022 09:41:49 +0000
Message-ID: <170874.rc979793762@nixpkgs.nixlore.dev>
In-Reply-To: <170874.rc979750479@nixpkgs.nixlore.dev>
References: <170874@nixpkgs.nixlore.dev> <170874.rc979750479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170874#discussion_r979793762
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/overgrowth/default.nix b/pkgs/games/overgrowth/default.nix
> @@ -0,0 +1,55 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, makeDesktopItem
> +, libGL, libGLU, SDL2, SDL2_net, gtk2, glib, bzip2
> +, openal, libogg, libvorbis, libjpeg, freetype
> +, overgrowth-data ? "" }:

It is not (necessarily) a package but a path to the data.  Is there anyway to provide a build-time configuration, perhaps naming it less ambiguously?
