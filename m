From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] python3Packages.crccheck: 0.6 -> 1.0
Date: Tue, 19 Jan 2021 13:10:11 +0000
Message-ID: <99446.rc560164302@nixpkgs.nixlore.dev>
In-Reply-To: <99446.patch.77ab38b22e1d@nixpkgs.nixlore.dev>
References: <99446@nixpkgs.nixlore.dev> <99446.patch.77ab38b22e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99446#discussion_r560164302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crccheck/default.nix b/pkgs/development/python-modules/crccheck/default.nix
> @@ -1,18 +1,20 @@
>  { lib, stdenv, buildPythonPackage, fetchPypi
> +{ lib, stdenv, buildPythonPackage, fetchPypi, isPy3k
>  , nose }:

```suggestion
{ lib, stdenv, buildPythonPackage, fetchPypi, isPy3k, nose }:
```
