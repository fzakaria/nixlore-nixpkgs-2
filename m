From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedroid: init at 1.2.1
Date: Mon, 25 Jan 2021 16:16:15 +0000
Message-ID: <110433.rc563849776@nixpkgs.nixlore.dev>
In-Reply-To: <110433.patch.f3c09e4531ef@nixpkgs.nixlore.dev>
References: <110433@nixpkgs.nixlore.dev> <110433.patch.f3c09e4531ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110433#discussion_r563849776
X-GitHub-Login: SuperSandro2000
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

Is there any downside if we enabled this by default?
