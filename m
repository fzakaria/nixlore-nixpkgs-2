From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.mkDerivation: use lib.{fix,extends} instead of //
Date: Wed, 04 May 2022 15:48:47 +0000
Message-ID: <171543.rc864998560@nixpkgs.nixlore.dev>
In-Reply-To: <171543.patch.4d32075a0e08@nixpkgs.nixlore.dev>
References: <171543@nixpkgs.nixlore.dev> <171543.patch.4d32075a0e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171543#discussion_r864998560
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
> @@ -1,10 +1,10 @@
>  { mkDerivation, fetchurl, makeWrapper, lib, php }:
> -mkDerivation rec {
> +mkDerivation(finalAttrs: {

Function arguments should be separated by a space.
