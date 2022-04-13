From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-lightning: fix build, add deps
Date: Wed, 13 Apr 2022 09:19:27 +0000
Message-ID: <168406.rc849267795@nixpkgs.nixlore.dev>
In-Reply-To: <168406.patch.f6827e1c4cb1@nixpkgs.nixlore.dev>
References: <168406@nixpkgs.nixlore.dev> <168406.patch.f6827e1c4cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168406#discussion_r849267795
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeprecate/default.nix b/pkgs/development/python-modules/pydeprecate/default.nix
> @@ -0,0 +1,23 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyDeprecate";

pname should stay the same as the attribute name, so without uppercase.
In fetchPypi you can use the one with uppercase
