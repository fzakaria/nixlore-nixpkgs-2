From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colobot: init at 0.1.12-alpha
Date: Sat, 28 Nov 2020 19:14:19 +0000
Message-ID: <103077.rc532095821@nixpkgs.nixlore.dev>
In-Reply-To: <103077.rc519189405@nixpkgs.nixlore.dev>
References: <103077@nixpkgs.nixlore.dev> <103077.rc519189405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103077#discussion_r532095821
X-GitHub-Login: doronbehar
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

@freezeboy Ideally the comment saying updates to this derivation should go along with updates to `./data.nix`, should be here, right above the version, and it shouldn't have typos :)
