From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sphinxHook: Add support for multiple builders
Date: Tue, 23 Aug 2022 17:06:22 +0000
Message-ID: <188032.rc952901250@nixpkgs.nixlore.dev>
In-Reply-To: <188032.patch.986c31401e06@nixpkgs.nixlore.dev>
References: <188032@nixpkgs.nixlore.dev> <188032.patch.986c31401e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188032#discussion_r952901250
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1261,15 +1306,16 @@ are used in `buildPythonPackage`.
>  - `pythonCatchConflictsHook` to check whether a Python package is not already existing.
>  - `pythonImportsCheckHook` to check whether importing the listed modules works.
>  - `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
> +- `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
> +  See [example usage](#using-pythonrelaxdepshook).
>  - `setuptoolsBuildHook` to build a wheel using `setuptools`.
>  - `setuptoolsCheckHook` to run tests with `python setup.py test`.
> +- `sphinxHook` to build coumentation and manages using Sphinx.

documentation, s/manages/manage? (I'm no native speaker, but I think it is infinitive form here)
