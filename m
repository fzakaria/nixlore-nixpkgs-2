From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.werkzeug: 2.2.3 -> 2.3.6
Date: Wed, 09 Aug 2023 00:29:31 +0000
Message-ID: <245145.rc1287807788@nixpkgs.nixlore.dev>
In-Reply-To: <245145.patch.dbcce779f33b@nixpkgs.nixlore.dev>
References: <245145@nixpkgs.nixlore.dev> <245145.patch.dbcce779f33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245145#discussion_r1287807788
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
> @@ -15,17 +16,21 @@
> [...]
>  buildPythonPackage rec {
>    pname = "werkzeug";
> -  version = "2.2.3";
> -  format = "setuptools";
> +  version = "2.3.6";
> +  format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

This version of werkzeug dropped support for Python 3.7.
