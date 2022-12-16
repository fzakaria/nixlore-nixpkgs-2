From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: add package tests
Date: Fri, 16 Dec 2022 19:59:34 +0000
Message-ID: <205770.rc1051111748@nixpkgs.nixlore.dev>
In-Reply-To: <205770.rc1051067057@nixpkgs.nixlore.dev>
References: <205770@nixpkgs.nixlore.dev> <205770.rc1051067057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205770#discussion_r1051111748
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -13,7 +14,7 @@
>  , python3
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

See above for why I recommended using `rec` instead of `finalAttrs` for the version attribute.
