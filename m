From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 07 Jul 2022 23:58:41 +0000
Message-ID: <177538.rc916359621@nixpkgs.nixlore.dev>
In-Reply-To: <177538.rc916224841@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.rc916224841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916359621
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -27,7 +27,7 @@
>  # it may be worth thinking about using multiple derivation outputs
>  # In that case its about 6MB which could be separated
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

see postFixup
