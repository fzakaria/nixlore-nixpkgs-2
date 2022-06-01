From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btdu: 0.3.1 -> 0.4.0
Date: Wed, 01 Jun 2022 20:17:29 +0000
Message-ID: <175821.rc887262143@nixpkgs.nixlore.dev>
In-Reply-To: <175821.rc887258436@nixpkgs.nixlore.dev>
References: <175821@nixpkgs.nixlore.dev> <175821.rc887258436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175821#discussion_r887262143
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
> @@ -1,23 +1,23 @@
>  {stdenv, lib, fetchurl, dub, ncurses, ldc, zlib, removeReferencesTo }:
>  
>  let
> -    _d_ae_ver              = "0.0.3100";
> +    _d_ae_ver              = "0.0.3141";

Thanks for the review! There is no version change for those inputs, so there nothing to change them to:

https://github.com/dlang-community/containers/releases
https://github.com/D-Programming-Deimos/ncurses/tags
