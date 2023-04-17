From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 16:16:12 +0000
Message-ID: <225401.rc1168977112@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1168571417@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1168571417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168977112
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phan/default.nix b/pkgs/development/php-packages/phan/default.nix
> @@ -1,33 +1,23 @@
> [...]
> -, fetchurl
> -, makeWrapper
> -}:
> -let
> -  php' = php.withExtensions ({ enabled, all }: enabled ++ [ all.ast ]);
> -in
> -mkDerivation rec {
> +{ lib, fetchFromGitHub, php }@inputs:

Done.
