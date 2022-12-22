From: "luizirber" <luizirber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.screed: init at 1.1.1
Date: Thu, 22 Dec 2022 17:35:24 +0000
Message-ID: <205878.rc1055694265@nixpkgs.nixlore.dev>
In-Reply-To: <205878.rc1055175670@nixpkgs.nixlore.dev>
References: <205878@nixpkgs.nixlore.dev> <205878.rc1055175670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205878#discussion_r1055694265
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/screed/default.nix b/pkgs/development/python-modules/screed/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, fetchPypi
> +, buildPythonPackage
> +, pythonOlder
> +, bz2file
> +, setuptools
> +, setuptools_scm

Thank you! I followed how the package is named in PyPI and used in python imports, didn't notice the right name in Nixpkgs is with `-`
