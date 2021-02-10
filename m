From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-glib: fix build issue on clang 11
Date: Wed, 10 Feb 2021 07:40:37 +0000
Message-ID: <112615.rc573506995@nixpkgs.nixlore.dev>
In-Reply-To: <112615.rc573488466@nixpkgs.nixlore.dev>
References: <112615@nixpkgs.nixlore.dev> <112615.rc573488466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112615#discussion_r573506995
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
> @@ -13,6 +13,13 @@ in stdenv.mkDerivation rec {
>      sha256 = "0ixwyis47v5bkx6h8a1iqlw3638cxcv57ivxv4gw2gaig51my33j";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Makes sense, amended.
