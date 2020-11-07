From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colobot: init at 0.1.12-alpha
Date: Sat, 07 Nov 2020 15:39:07 +0000
Message-ID: <103077.rc519189405@nixpkgs.nixlore.dev>
In-Reply-To: <103077.patch.80bff15d7b9b@nixpkgs.nixlore.dev>
References: <103077@nixpkgs.nixlore.dev> <103077.patch.80bff15d7b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103077#discussion_r519189405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/colobot/default.nix b/pkgs/games/colobot/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, boost, SDL2, SDL2_image, SDL2_ttf, libpng
> +, glew, gettext, libsndfile, libvorbis, libogg, physfs, openal
> +, xmlstarlet, doxygen, python3, colobot-data }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "colobot";
> +  version = "0.1.12-alpha";

We should probably add a comment to also update the data derivation and vice versa.
