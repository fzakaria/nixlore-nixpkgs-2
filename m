From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lice: 0.4 -> 0.6
Date: Wed, 17 Feb 2021 13:27:33 +0000
Message-ID: <112895.rc577608647@nixpkgs.nixlore.dev>
In-Reply-To: <112895.patch.09a4c9ff8860@nixpkgs.nixlore.dev>
References: <112895@nixpkgs.nixlore.dev> <112895.patch.09a4c9ff8860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112895#discussion_r577608647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lice/default.nix b/pkgs/tools/misc/lice/default.nix
> @@ -1,18 +1,20 @@
> -{ lib, fetchFromGitHub, python3Packages }:
> +{ lib, buildPythonPackage, fetchPypi , setuptools, pytestCheckHook }:
>  
> -python3Packages.buildPythonPackage rec {
> +buildPythonPackage rec {

```suggestion
```
