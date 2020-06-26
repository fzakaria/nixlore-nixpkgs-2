From: "dmrauh" <dmrauh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simpy: add missing dependency
Date: Fri, 26 Jun 2020 06:38:50 +0000
Message-ID: <90598.rc445995309@nixpkgs.nixlore.dev>
In-Reply-To: <90598.rc445173498@nixpkgs.nixlore.dev>
References: <90598@nixpkgs.nixlore.dev> <90598.rc445173498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90598#discussion_r445995309
X-GitHub-Login: dmrauh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpy/default.nix b/pkgs/development/python-modules/simpy/default.nix
> @@ -1,4 +1,5 @@
> -{ buildPythonPackage, fetchPypi, lib, setuptools_scm, pytestCheckHook }:
> +{ buildPythonPackage, fetchPypi, lib, setuptools, setuptools_scm
> +, pytestCheckHook }:
>  
>  buildPythonPackage rec {
>    pname = "simpy";

I've disabled Python 2 compatibility, since Python 3.6 is the minimum supported version.
