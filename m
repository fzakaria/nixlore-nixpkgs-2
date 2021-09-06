From: "jljusten" <jljusten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rigsofrods: 0.4.7.0 -> 2021.04
Date: Mon, 06 Sep 2021 06:09:17 +0000
Message-ID: <131564.rc702610019@nixpkgs.nixlore.dev>
In-Reply-To: <131564.rc687557516@nixpkgs.nixlore.dev>
References: <131564@nixpkgs.nixlore.dev> <131564.rc687557516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131564#discussion_r702610019
X-GitHub-Login: jljusten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
> @@ -34,12 +54,13 @@ stdenv.mkDerivation rec {
>       libXxf86vm libICE
>       libXrender
>       SDL2
> +     pugixml
>     ] ++ lib.optional withNvidiaCg nvidia_cg_toolkit;
>  
>    meta = {

@luc65r: Sounds like you might have some bigger rework plans, but I put some "fixup" patches based on @SuperSandro2000's suggestions into this branch. I also had to bump the mysocketw version to 3.10.27 to get it to build with openssl.

https://github.com/jljusten/nixpkgs/commits/rigsofrods-2021.04
