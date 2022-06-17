From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Fri, 17 Jun 2022 09:51:26 +0000
Message-ID: <177735.rc899963214@nixpkgs.nixlore.dev>
In-Reply-To: <177735.patch.cd40c17a41c1@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.patch.cd40c17a41c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r899963214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-celery-email/default.nix b/pkgs/development/python-modules/django-celery-email/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [
> +    django
> +    django-appconf
> +    celery
> +  ];
> +
> +  # Disable check because they require a configured celery environment
> +  doCheck = false;

Please double check upstreams CI to make sure we can't easily run tests.
