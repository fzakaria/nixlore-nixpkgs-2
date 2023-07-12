From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-cacheops: update, fix build, refactor to run all tests
Date: Wed, 12 Jul 2023 17:36:49 +0000
Message-ID: <243108.rc1261503322@nixpkgs.nixlore.dev>
In-Reply-To: <243108.patch.94e8d5f9e79f@nixpkgs.nixlore.dev>
References: <243108@nixpkgs.nixlore.dev> <243108.patch.94e8d5f9e79f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243108#discussion_r1261503322
X-GitHub-Login: leona-ya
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

why use `pkgs.redis` instead of `redis`?
