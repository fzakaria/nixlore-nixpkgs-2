From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-debug-toolbar: init at 3.2.2
Date: Mon, 11 Oct 2021 20:06:57 +0000
Message-ID: <137662.rc726539029@nixpkgs.nixlore.dev>
In-Reply-To: <137662.rc726503306@nixpkgs.nixlore.dev>
References: <137662@nixpkgs.nixlore.dev> <137662.rc726503306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137662#discussion_r726539029
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    sphinxcontrib-spelling
> +  ];
> +
> +  propagatedBuildInputs = [
> +    django
> +    django-jinja
> +    sqlparse
> +  ];

In fact `jinja2` should probably be added to `checkInputs`.
