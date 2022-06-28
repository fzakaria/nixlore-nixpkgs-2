From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Tue, 28 Jun 2022 17:59:17 +0000
Message-ID: <177735.rc908789925@nixpkgs.nixlore.dev>
In-Reply-To: <177735.rc899963495@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.rc899963495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r908789925
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-celery-beat/default.nix b/pkgs/development/python-modules/django-celery-beat/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    python-crontab
> +    celery
> +    django-timezone-field
> +    tzdata
> +  ];
> +
> +  # Tests stuck at test_model.py
> +  doCheck = false;

Tried it but somehow I'm unable to disable specific tests. Nether by name or file path :(
