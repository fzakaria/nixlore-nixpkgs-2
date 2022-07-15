From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jupyter-server-mathjax, python3Packages.nbdime: fix build on darwin
Date: Fri, 15 Jul 2022 09:17:10 +0000
Message-ID: <181493.rc921979364@nixpkgs.nixlore.dev>
In-Reply-To: <181493.patch.4fddc3c9ea64@nixpkgs.nixlore.dev>
References: <181493@nixpkgs.nixlore.dev> <181493.patch.4fddc3c9ea64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181493#discussion_r921979364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
> @@ -33,6 +36,24 @@ buildPythonPackage rec {
> [...]
> +    GitPython
> +    notebook
> +    jinja2
> +  ];
> +
>    checkInputs = [
>      hypothesis
>      pytest-cov

```suggestion
```
also we don't want to generate coverage
