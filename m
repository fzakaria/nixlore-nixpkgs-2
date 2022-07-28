From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vte: fix cross
Date: Thu, 28 Jul 2022 13:28:03 +0000
Message-ID: <183278.rc932218663@nixpkgs.nixlore.dev>
In-Reply-To: <183278.patch.8cad580eddac@nixpkgs.nixlore.dev>
References: <183278@nixpkgs.nixlore.dev> <183278.patch.8cad580eddac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183278#discussion_r932218663
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -61,6 +61,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      fribidi
> +    gobject-introspection

Possibly because of https://github.com/NixOS/nixpkgs/pull/177538#discussion_r896125213
