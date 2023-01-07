From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Sat, 07 Jan 2023 13:51:29 +0000
Message-ID: <209451.rc1064006473@nixpkgs.nixlore.dev>
In-Reply-To: <209451@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#discussion_r1064006473
X-GitHub-Login: FRidh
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

Why do we need to create another derivation that has the patches applied?
