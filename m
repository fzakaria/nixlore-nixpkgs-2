From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 11 Apr 2023 19:28:22 +0000
Message-ID: <225401.rc1163237665@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1161323907@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1161323907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163237665
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
> @@ -1,32 +1,27 @@
> -{ mkDerivation, fetchurl, makeWrapper, lib, php }:
> +{ buildPHPproject, fetchFromGitHub, lib }:
>  
> -mkDerivation (finalAttrs: {
> +buildPHPproject rec {

Sorry I pushed an erroneous commit this morning.
