From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkscape: 1.2.2 -> 1.3, lib2geom: 1.2.2 -> 1.3
Date: Mon, 21 Aug 2023 16:18:41 +0000
Message-ID: <245431.rc1300349229@nixpkgs.nixlore.dev>
In-Reply-To: <245431.rc1300272024@nixpkgs.nixlore.dev>
References: <245431@nixpkgs.nixlore.dev> <245431.rc1300272024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245431#discussion_r1300349229
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -58,11 +59,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "inkscape";
> -  version = "1.2.2";
> +  version = "1.3";
>  
>    src = fetchurl {
>      url = "https://media.inkscape.org/dl/resources/file/inkscape-${version}.tar.xz";

I will do the change when the other two issues upstream get fixed.
