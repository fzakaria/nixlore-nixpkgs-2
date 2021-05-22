From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cocotb: 1.5.1 -> 1.5.2
Date: Sat, 22 May 2021 02:05:45 +0000
Message-ID: <116168.rc637339153@nixpkgs.nixlore.dev>
In-Reply-To: <116168.patch.0f2201119b41@nixpkgs.nixlore.dev>
References: <116168@nixpkgs.nixlore.dev> <116168.patch.0f2201119b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116168#discussion_r637339153
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
> @@ -1,19 +1,28 @@
> -{ lib, stdenv, buildPythonPackage, fetchFromGitHub, setuptools, swig, verilog }:
> +{ lib
> +, stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, setuptools
> +, setuptools_scm

```suggestion
, setuptools-scm
```
