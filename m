From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] games: /s/name/pname&version/
Date: Tue, 22 Jun 2021 21:50:06 +0000
Message-ID: <127823.rc656606081@nixpkgs.nixlore.dev>
In-Reply-To: <127823.patch.ce3b463c7900@nixpkgs.nixlore.dev>
References: <127823@nixpkgs.nixlore.dev> <127823.patch.ce3b463c7900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127823#discussion_r656606081
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ultimatestunts/default.nix b/pkgs/games/ultimatestunts/default.nix
> @@ -1,10 +1,11 @@
>  {lib, stdenv, fetchurl, SDL, libGLU, libGL, SDL_image, freealut, openal, libvorbis,
>  pkg-config}:
>  
> -stdenv.mkDerivation {
> -  name = "ultimate-stunts-0.7.6.1";
> +stdenv.mkDerivation rev {

/s/rev/rec
