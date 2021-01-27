From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedroid: init at 1.2.1
Date: Wed, 27 Jan 2021 17:57:41 +0000
Message-ID: <110433.rc565517440@nixpkgs.nixlore.dev>
In-Reply-To: <110433.rc563849776@nixpkgs.nixlore.dev>
References: <110433@nixpkgs.nixlore.dev> <110433.rc563849776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110433#discussion_r565517440
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_mixer/default.nix b/pkgs/development/libraries/SDL_mixer/default.nix
> @@ -1,4 +1,9 @@
> -{ stdenv, lib, fetchurl, SDL, libogg, libvorbis, smpeg, enableNativeMidi ? false, fluidsynth ? null }:
> +{ stdenv, lib, fetchurl
> +, SDL, libogg, libvorbis, smpeg, libmikmod
> +, fluidsynth
> +, enableNativeMidi ? false
> +, enableMusicMod ? false

Okay, will do so in a second! :-)
