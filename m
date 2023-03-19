From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-redis: fix build and add pyopenssl
Date: Sun, 19 Mar 2023 10:35:02 +0000
Message-ID: <221974.rc1141326928@nixpkgs.nixlore.dev>
In-Reply-To: <221974.rc1141324926@nixpkgs.nixlore.dev>
References: <221974@nixpkgs.nixlore.dev> <221974.rc1141324926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221974#discussion_r1141326928
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-pyopenssl/default.nix b/pkgs/development/python-modules/types-pyopenssl/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, cryptography
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "types-pyOpenSSL";

it doesn't find the package on pypi when normalized
EDIT: forget it, saw your next comment
