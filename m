From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydrus: 474 -> 477
Date: Thu, 10 Mar 2022 12:53:19 +0000
Message-ID: <163210.rc823686501@nixpkgs.nixlore.dev>
In-Reply-To: <163210.patch.dc07aeb38ddb@nixpkgs.nixlore.dev>
References: <163210@nixpkgs.nixlore.dev> <163210.patch.dc07aeb38ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163210#discussion_r823686501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    jinja2
> +    markdown
> +    mkdocs
> +    mkdocs-material-extensions
> +    pygments
> +    pymdown-extensions
> +  ];
> +

```suggestion

  # no tests for python
  doCheck = false;

```
