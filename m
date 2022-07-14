From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jupyter-server-mathjax, python3Packages.nbdime: fix build on darwin
Date: Thu, 14 Jul 2022 18:23:52 +0000
Message-ID: <181493.rc921452191@nixpkgs.nixlore.dev>
In-Reply-To: <181493.patch.4fddc3c9ea64@nixpkgs.nixlore.dev>
References: <181493@nixpkgs.nixlore.dev> <181493.patch.4fddc3c9ea64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181493#discussion_r921452191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
> @@ -33,6 +33,24 @@ buildPythonPackage rec {
> [...]
> +    colorama
> +    pygments
> +    tornado
> +    requests
> +    GitPython
> +    notebook
> +    jinja2
> +    ];

```suggestion
  ];
```
