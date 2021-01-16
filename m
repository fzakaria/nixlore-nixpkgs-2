From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fritzconnection: 1.2.1 -> 1.4.0
Date: Sat, 16 Jan 2021 13:36:25 +0000
Message-ID: <109525.rc558885316@nixpkgs.nixlore.dev>
In-Reply-To: <109525.patch.8f3670754111@nixpkgs.nixlore.dev>
References: <109525@nixpkgs.nixlore.dev> <109525.patch.8f3670754111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109525#discussion_r558885316
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
> @@ -1,33 +1,22 @@
> [...]
> +{ lib, stdenv, buildPythonPackage, pythonOlder, fetchFromGitHub, pytestCheckHook, requests }:
>  
>  buildPythonPackage rec {
>    pname = "fritzconnection";
> -  version = "1.2.1";
> +  version = "1.4.0";
>  
> +  # no tests on PyPI

:+1:
