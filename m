From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.holidays: fix build by adding korean-lunar-calendar dependency
Date: Mon, 14 Sep 2020 17:56:26 +0000
Message-ID: <97845.rc488119164@nixpkgs.nixlore.dev>
In-Reply-To: <97845.patch.9fb14d899da4@nixpkgs.nixlore.dev>
References: <97845@nixpkgs.nixlore.dev> <97845.patch.9fb14d899da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97845#discussion_r488119164
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
> @@ -1,4 +1,11 @@
> -{ stdenv, buildPythonPackage, fetchPypi, six, dateutil, convertdate }:
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, six
> +, dateutil
> +, convertdate
> +, korean-lunar-calendar

Sort these inputs alphabetically, and in ``propagatedBuildInputs``.
