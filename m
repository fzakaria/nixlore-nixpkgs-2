From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: update to 1.8.0, python3Packages.django-q: add gador as maintainer, switch to GitHub
Date: Mon, 08 Aug 2022 19:28:45 +0000
Message-ID: <185669.rc940590825@nixpkgs.nixlore.dev>
In-Reply-To: <185669.rc940584055@nixpkgs.nixlore.dev>
References: <185669@nixpkgs.nixlore.dev> <185669.rc940584055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185669#discussion_r940590825
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-q/default.nix b/pkgs/development/python-modules/django-q/default.nix
> @@ -1,24 +1,43 @@
> [...]
> +    arrow
> +    blessed
> +    django
> +    future
>    ];
>  
> +  # all checks need a running redis instance
>    doCheck = false;

Also FWIW, we actually _can_ run a redis server for the `checkPhase`, see how `django-redis` does it.
