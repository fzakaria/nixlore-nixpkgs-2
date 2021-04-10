From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.matplotlib: 3.3.4 -> 3.4.1
Date: Sat, 10 Apr 2021 15:02:42 +0000
Message-ID: <119008.rc611055416@nixpkgs.nixlore.dev>
In-Reply-To: <119008.patch.72a1c0cbc46a@nixpkgs.nixlore.dev>
References: <119008@nixpkgs.nixlore.dev> <119008.patch.72a1c0cbc46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119008#discussion_r611055416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -1,14 +1,16 @@
> -{ lib, stdenv, fetchPypi, python, buildPythonPackage, isPy3k, pycairo, backports_functools_lru_cache
> +{ lib, stdenv, fetchPypi, fetchzip, writeText, python
> +, buildPythonPackage, isPy3k, pycairo, pytestCheckHook
>  , which, cycler, dateutil, nose, numpy, pyparsing, sphinx, tornado, kiwisolver
> -, freetype, libpng, pkg-config, mock, pytz, pygobject3, gobject-introspection
> +, freetype, qhull, libpng, pkg-config, mock, pytz, pygobject3, gobject-introspection
>  , certifi, pillow
>  , enableGhostscript ? true, ghostscript ? null, gtk3

```suggestion
, enableGhostscript ? true, ghostscript, gtk3
```
