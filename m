From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pylint: 2.10.2 -> 2.11.1
Date: Sun, 10 Oct 2021 16:15:23 +0000
Message-ID: <141107.rc725662500@nixpkgs.nixlore.dev>
In-Reply-To: <141107.patch.069c053ec354@nixpkgs.nixlore.dev>
References: <141107@nixpkgs.nixlore.dev> <141107.patch.069c053ec354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141107#discussion_r725662500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
> @@ -7,39 +7,38 @@
> [...]
>    };
>  
> -  SETUPTOOLS_SCM_PRETEND_VERSION=version;
> -
> -  nativeBuildInputs = [
> -    setuptools-scm
> -  ];
> +  PBR_VERSION=version;

```suggestion
  PBR_VERSION = version;
```
