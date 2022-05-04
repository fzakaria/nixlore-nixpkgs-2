From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.mkDerivation: use lib.{fix,extends} instead of //
Date: Wed, 04 May 2022 16:05:05 +0000
Message-ID: <171543.rc865014985@nixpkgs.nixlore.dev>
In-Reply-To: <171543.rc864998845@nixpkgs.nixlore.dev>
References: <171543@nixpkgs.nixlore.dev> <171543.rc864998845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171543#discussion_r865014985
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
> @@ -1,10 +1,10 @@
>  { mkDerivation, fetchurl, makeWrapper, lib, php }:
> -mkDerivation rec {
> +mkDerivation(finalAttrs: {

you were confused by the same thing that i was :smile: update the docs so its less confusing?
