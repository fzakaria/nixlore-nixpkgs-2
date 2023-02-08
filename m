From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.mkDerivation: use lib.{fix,extends} instead of //
Date: Wed, 08 Feb 2023 18:20:38 +0000
Message-ID: <171543.rc1100520128@nixpkgs.nixlore.dev>
In-Reply-To: <171543.rc1100489892@nixpkgs.nixlore.dev>
References: <171543@nixpkgs.nixlore.dev> <171543.rc1100489892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171543#discussion_r1100520128
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
> @@ -1,11 +1,11 @@
>  { mkDerivation, fetchurl, makeWrapper, lib, php }:
>  
> -mkDerivation rec {
> +mkDerivation (finalAttrs: {

No, its just to prove https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes now works in packages using this mkDerivation.
