From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-cacheops: update, fix build, refactor to run all tests
Date: Wed, 12 Jul 2023 17:37:47 +0000
Message-ID: <243108.rc1261504521@nixpkgs.nixlore.dev>
In-Reply-To: <243108.rc1261503322@nixpkgs.nixlore.dev>
References: <243108@nixpkgs.nixlore.dev> <243108.rc1261503322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243108#discussion_r1261504521
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cacheops/default.nix b/pkgs/development/python-modules/django-cacheops/default.nix
> @@ -1,27 +1,41 @@
> [...]
> +, pytest-django
> +, mock
> +, dill
> +, jinja2
> +, before_after
>  , pythonOlder
> -, six
> +, pkgs

because redis in this context refers to python3.pkgs.redis, instead of the redis server package
