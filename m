From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btdu: 0.3.1 -> 0.4.0
Date: Wed, 01 Jun 2022 20:12:12 +0000
Message-ID: <175821.rc887258436@nixpkgs.nixlore.dev>
In-Reply-To: <175821.patch.08ad248db89f@nixpkgs.nixlore.dev>
References: <175821@nixpkgs.nixlore.dev> <175821.patch.08ad248db89f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175821#discussion_r887258436
X-GitHub-Login: thiagokokada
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

Can you explain to me why is this changed and the others are not?
