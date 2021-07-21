From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pybtex: add missing setuptools dependency
Date: Wed, 21 Jul 2021 21:40:18 +0000
Message-ID: <130944.rc674364605@nixpkgs.nixlore.dev>
In-Reply-To: <130944.patch.4ddea51be2fc@nixpkgs.nixlore.dev>
References: <130944@nixpkgs.nixlore.dev> <130944.patch.4ddea51be2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130944#discussion_r674364605
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybtex/default.nix b/pkgs/development/python-modules/pybtex/default.nix
> @@ -1,11 +1,16 @@
> -{ lib, buildPythonPackage, fetchPypi, latexcodec, pyyaml }:
> +{ lib, buildPythonPackage, fetchPypi
> +, latexcodec, pyyaml, setuptools }:

```suggestion
{ lib
, buildPythonPackage
, fetchPypi
, latexcodec
, pyyaml
, setuptools
}:
```

It's the code style we use these days. It enables easier parseable diffs and it touches less lines in a change, so merges are less prone to conflicts.
