From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbb: install pkg-config file
Date: Tue, 11 May 2021 15:18:13 +0000
Message-ID: <122587.rc630274888@nixpkgs.nixlore.dev>
In-Reply-To: <122587.patch.d8258b513d6a@nixpkgs.nixlore.dev>
References: <122587@nixpkgs.nixlore.dev> <122587.patch.d8258b513d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122587#discussion_r630274888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,22 +1,46 @@
> -{ lib, stdenv, fetchFromGitHub, fixDarwinDylibNames, compiler ? if stdenv.cc.isClang then "clang" else null, stdver ? null }:
> +{ lib
> +, stdenv
> +, fetchurl
> +, fetchFromGitHub
> +, fixDarwinDylibNames
> +, compiler ? if stdenv.cc.isClang then "clang" else null
> +, stdver ? null

Do these need to be overwritable?
