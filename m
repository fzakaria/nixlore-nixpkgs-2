From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.construct: 2.9.45 -> 2.10.56
Date: Tue, 11 Aug 2020 16:31:26 +0000
Message-ID: <95189.rc468711920@nixpkgs.nixlore.dev>
In-Reply-To: <95189.patch.89f51ae94910@nixpkgs.nixlore.dev>
References: <95189@nixpkgs.nixlore.dev> <95189.patch.89f51ae94910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95189#discussion_r468711920
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/construct/default.nix b/pkgs/development/python-modules/construct/default.nix
> @@ -1,27 +1,24 @@
> [...]
> -, six, pytest, arrow
> +{ stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder
> +, six, pytestCheckHook, pytest-benchmark, numpy, arrow, ruamel_yaml
>  }:
>  
>  buildPythonPackage rec {
>    pname   = "construct";
> -  version = "2.9.45";

The commit message disagrees about the old version number.
