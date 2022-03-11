From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Fri, 11 Mar 2022 22:57:58 +0000
Message-ID: <162624.rc825178663@nixpkgs.nixlore.dev>
In-Reply-To: <162624@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825178663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mkdocs-material-extensions
> +    pygments
> +    pymdown-extensions
> +  ];
> +
> +  pythonImportsCheck = [ "material" ];
> +
> +  doCheck = false;

```suggestion
  # no tests
  doCheck = false;
```
