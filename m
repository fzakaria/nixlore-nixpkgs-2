From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] universal-ctags: bump to p5.9.20210124.0 from git tags
Date: Sat, 30 Jan 2021 01:13:13 +0000
Message-ID: <111216.rc567172285@nixpkgs.nixlore.dev>
In-Reply-To: <111216.rc567133714@nixpkgs.nixlore.dev>
References: <111216@nixpkgs.nixlore.dev> <111216.rc567133714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111216#discussion_r567172285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
> @@ -1,17 +1,17 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, perl, pythonPackages, libiconv, jansson }:
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, perl, python3Packages, libiconv, jansson }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "universal-ctags";
> -  version = "unstable-2019-07-30";
> +  version = "p5.9.20210124.0";

The version number is probably just `5.9.20210124.0` and the p can be added when fetching.
