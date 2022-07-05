From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Tue, 05 Jul 2022 12:45:39 +0000
Message-ID: <177735.rc913755603@nixpkgs.nixlore.dev>
In-Reply-To: <177735.patch.970fd4de3c0b@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.patch.970fd4de3c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r913755603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    django
> +    redis
> +    celery
> +  ];
> +
> +  checkInputs = [
> +    pytest-django
> +    pytest-cov

```suggestion
```
we don't want to generate coverage. Please remove it from the config files that add the --cov flags, too.
