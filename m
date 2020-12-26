From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: init at 1.1.1
Date: Sat, 26 Dec 2020 19:52:18 +0000
Message-ID: <107652.rc549025468@nixpkgs.nixlore.dev>
In-Reply-To: <107652.rc549017660@nixpkgs.nixlore.dev>
References: <107652@nixpkgs.nixlore.dev> <107652.rc549017660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107652#discussion_r549025468
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathics/default.nix b/pkgs/applications/science/math/mathics/default.nix
> @@ -0,0 +1,79 @@
> +{ lib, fetchFromGitHub, fetchPypi, buildPythonPackage, buildPythonApplication, isPy3k
> +, glibcLocales, mpmath
> +, numpy, pint, django_3, dateutil, llvmlite, requests, palettable, setuptools, wordcloud, scikitimage, python3
> +, substituteAll
> +}:
> +
> +let
> +  sym = buildPythonPackage rec {

Mathics requires sympy 1.7. But maybe I should indeed update sympy in nixpkgs.
