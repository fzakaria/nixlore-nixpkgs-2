From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pgspecial: add configobj to checkInputs
Date: Wed, 28 Apr 2021 02:02:26 +0000
Message-ID: <120949.rc621753466@nixpkgs.nixlore.dev>
In-Reply-To: <120949.rc621711517@nixpkgs.nixlore.dev>
References: <120949@nixpkgs.nixlore.dev> <120949.rc621711517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120949#discussion_r621753466
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgspecial/default.nix b/pkgs/development/python-modules/pgspecial/default.nix
> @@ -1,4 +1,11 @@
> -{ lib, buildPythonPackage, fetchPypi, pytest, psycopg2, click, sqlparse }:
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pytest

There are no pyc files there during the check phase, and there shouldn't be anyway with Python >= 3.8 so I'm dropping that bit
