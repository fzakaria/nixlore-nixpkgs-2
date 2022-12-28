From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.9.2 -> 1.10.2
Date: Wed, 28 Dec 2022 00:06:23 +0000
Message-ID: <206835.rc1057984797@nixpkgs.nixlore.dev>
In-Reply-To: <206835.patch.74bd5de88872@nixpkgs.nixlore.dev>
References: <206835@nixpkgs.nixlore.dev> <206835.patch.74bd5de88872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206835#discussion_r1057984797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-celery-results/default.nix b/pkgs/development/python-modules/django-celery-results/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    celery
> +    django
> +  ];
> +
> +  # Tests need access to a database.
> +  doCheck = false;

pythonImportsCheck is missing
