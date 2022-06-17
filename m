From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Fri, 17 Jun 2022 09:51:50 +0000
Message-ID: <177735.rc899963495@nixpkgs.nixlore.dev>
In-Reply-To: <177735.patch.424961519ae4@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.patch.424961519ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r899963495
X-GitHub-Login: SuperSandro2000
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

Then we should disable that one check or file instead of everything.
