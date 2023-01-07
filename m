From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Sat, 07 Jan 2023 15:20:52 +0000
Message-ID: <209451.rc1064015358@nixpkgs.nixlore.dev>
In-Reply-To: <209451.rc1064006473@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev> <209451.rc1064006473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#discussion_r1064015358
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit-hook-ensure-sops/default.nix b/pkgs/development/python-modules/pre-commit-hook-ensure-sops/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, buildPythonPackage, applyPatches, fetchFromGitHub, ruamel-yaml }:
> +
> +buildPythonPackage rec {
> +  pname = "pre-commit-hook-ensure-sops";
> +  version = "1.1";
> +
> +  src = applyPatches {

Fixed.
