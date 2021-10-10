From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Sun, 10 Oct 2021 16:13:20 +0000
Message-ID: <140627.rc725662214@nixpkgs.nixlore.dev>
In-Reply-To: <140627.r775687524@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.r775687524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r725662214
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
