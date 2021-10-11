From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Mon, 11 Oct 2021 14:04:10 +0000
Message-ID: <140627.rc726149051@nixpkgs.nixlore.dev>
In-Reply-To: <140627.rc725662214@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.rc725662214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r726149051
X-GitHub-Login: superherointj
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

Done
