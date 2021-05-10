From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falcon: 2013-09-19 -> unstable-2018-10-23
Date: Mon, 10 May 2021 00:50:24 +0000
Message-ID: <108040.rc628981339@nixpkgs.nixlore.dev>
In-Reply-To: <108040.rc628932357@nixpkgs.nixlore.dev>
References: <108040@nixpkgs.nixlore.dev> <108040.rc628932357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108040#discussion_r628981339
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/falcon/default.nix b/pkgs/development/interpreters/falcon/default.nix
> @@ -1,14 +1,14 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, pcre, zlib, sqlite }:
> +{ lib, gccStdenv, fetchFromGitHub, cmake, pkg-config, pcre, zlib, sqlite }:

Otherwise the build fails on darwin with clang.
