From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/python: add pytestCheckHook section
Date: Mon, 17 Aug 2020 20:07:17 +0000
Message-ID: <95700.rc471746500@nixpkgs.nixlore.dev>
In-Reply-To: <95700.patch.233dc9c7d189@nixpkgs.nixlore.dev>
References: <95700@nixpkgs.nixlore.dev> <95700.patch.233dc9c7d189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95700#discussion_r471746500
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -538,6 +538,95 @@ buildPythonPackage rec {
> [...]
> +#### Testing Python Packages
> +
> +It is highly encouraged to have testing as part of the package build. This
> +helps to avoid situations where the package was able to build and install,
> +but is not usable at runtime. Currently, all packages will use the `test`
> +command provided by the setup.py. However, this is currently deprecated
> +https://github.com/pypa/setuptools/pull/1878 and your package should provide
> +it's own checkPhase.

```suggestion
its own checkPhase.
```
