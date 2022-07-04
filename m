From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 19:54:47 +0000
Message-ID: <174634.rc913247143@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913247143
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grantlee/default.nix b/pkgs/development/libraries/grantlee/default.nix
> @@ -1,34 +1,28 @@
> -{ lib, stdenv, fetchurl, qt4, cmake }:
> +{ lib, mkDerivation, fetchFromGitHub, qtbase, cmake }:
>  
> -stdenv.mkDerivation rec {
> +mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
