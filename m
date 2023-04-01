From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 01 Apr 2023 19:27:29 +0000
Message-ID: <224248.rc1155159545@nixpkgs.nixlore.dev>
In-Reply-To: <224248.rc1155146863@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.rc1155146863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1155159545
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,41 @@
> +{lib, stdenv, makeDesktopItem, copyDesktopItems, fetchurl, SDL, SDL_mixer, SDL_ttf}:
> +
> +stdenv.mkDerivation rec {
> +   pname = "hex-a-hop";
> +   version = "1.1.0";
> +
> +   src = fetchurl {

And the import, done in 81724c9c8625f0ee91d93a4b19ee3bbbee56a96a
