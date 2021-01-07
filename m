From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: init at 1.1.1
Date: Thu, 07 Jan 2021 13:28:55 +0000
Message-ID: <107652.rc553326598@nixpkgs.nixlore.dev>
In-Reply-To: <107652.patch.cb086e1e17c9@nixpkgs.nixlore.dev>
References: <107652@nixpkgs.nixlore.dev> <107652.patch.cb086e1e17c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107652#discussion_r553326598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathics/default.nix b/pkgs/applications/science/math/mathics/default.nix
> @@ -0,0 +1,50 @@
> +{ lib, fetchFromGitHub, fetchPypi, buildPythonPackage, buildPythonApplication, isPy3k
> +, glibcLocales, mpmath
> +, sympy, numpy, pint, django_3, dateutil, llvmlite, requests, palettable, setuptools, wordcloud, scikitimage, python3

```suggestion
, sympy, numpy, pint, django_3, dateutil, llvmlite, requests, palettable, setuptools, wordcloud, scikitimage, python
```
