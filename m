From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Wed, 29 Jun 2022 17:47:29 +0000
Message-ID: <177735.rc910244567@nixpkgs.nixlore.dev>
In-Reply-To: <177735.rc899961569@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.rc899961569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r910244567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    celery
> +    pytest-django
> +    pytest-cov
> +    pytest
> +    mock
> +  ];
> +  # Disable check because it requires a running Django instance
> +  doCheck = false;

You probably want to overwrite that like https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/portmod/default.nix#L42
