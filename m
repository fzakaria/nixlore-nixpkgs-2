From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] universal-ctags: bump to p5.9.20210124.0 from git tags
Date: Fri, 29 Jan 2021 22:43:20 +0000
Message-ID: <111216.rc567133714@nixpkgs.nixlore.dev>
In-Reply-To: <111216.patch.507b96eb3090@nixpkgs.nixlore.dev>
References: <111216@nixpkgs.nixlore.dev> <111216.patch.507b96eb3090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111216#discussion_r567133714
X-GitHub-Login: bobrik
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

`p` here is a bit confusing, since I cannot do uninstall of `universal-ctags`. Not sure what's the right way to address this.
