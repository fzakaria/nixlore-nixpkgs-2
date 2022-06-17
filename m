From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Fri, 17 Jun 2022 09:50:17 +0000
Message-ID: <177735.rc899962303@nixpkgs.nixlore.dev>
In-Reply-To: <177735.patch.970fd4de3c0b@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.patch.970fd4de3c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r899962303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sphinx
> +    setuptools_scm
> +    django
> +    redis
> +    celery
> +    pytest-django
> +    pytest-cov
> +    pytest

Please use pytestCheckHook. This could also be the source of the test failures.
