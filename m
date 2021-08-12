From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rigsofrods: 0.4.7.0 -> 2021.04
Date: Thu, 12 Aug 2021 20:14:27 +0000
Message-ID: <131564.rc688053247@nixpkgs.nixlore.dev>
In-Reply-To: <131564.rc687557516@nixpkgs.nixlore.dev>
References: <131564@nixpkgs.nixlore.dev> <131564.rc687557516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131564#discussion_r688053247
X-GitHub-Login: luc65r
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

I got told not to do this https://github.com/NixOS/nixpkgs/pull/89793#discussion_r523732488

But I plan on rewriting ogre packages, because it's messy and full of duplication.
