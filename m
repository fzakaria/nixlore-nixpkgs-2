From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc, minizincide: 2.4.3 -> 2.5.3
Date: Tue, 09 Feb 2021 14:01:35 +0000
Message-ID: <112514.rc572907014@nixpkgs.nixlore.dev>
In-Reply-To: <112514.patch.9da3fd6a0974@nixpkgs.nixlore.dev>
References: <112514@nixpkgs.nixlore.dev> <112514.patch.9da3fd6a0974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112514#discussion_r572907014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -1,19 +1,20 @@
> -{ lib, stdenv, fetchFromGitHub, qtbase, qtwebengine, qtwebkit, qmake, makeWrapper, minizinc }:
> +{ lib, mkDerivation, fetchFromGitHub, qtbase, qtwebengine, qtwebkit, qmake, minizinc }:
>  let
> -  version = "2.4.3";
> +  version = "2.5.3";
>  in
> -stdenv.mkDerivation {
> +mkDerivation {

I am not sure if this breaks something.
