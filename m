From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Thu, 23 Feb 2023 01:29:08 +0000
Message-ID: <209451.rc1115163502@nixpkgs.nixlore.dev>
In-Reply-To: <209451.r1310508806@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev> <209451.r1310508806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#discussion_r1115163502
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit-hook-ensure-sops/default.nix b/pkgs/development/python-modules/pre-commit-hook-ensure-sops/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildPythonPackage, applyPatches, fetchFromGitHub, ruamel-yaml }:
> +
> +buildPythonPackage rec {
> +  pname = "pre-commit-hook-ensure-sops";
> +  version = "1.1";

Set the format explicitly.

```suggestion
  pname = "pre-commit-hook-ensure-sops";
  version = "1.1";
  format = "setuptools";
```
