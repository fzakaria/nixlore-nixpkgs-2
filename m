From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: update to 1.8.0, python3Packages.django-q: add gador as maintainer, switch to GitHub
Date: Mon, 08 Aug 2022 21:59:20 +0000
Message-ID: <185669.rc940700189@nixpkgs.nixlore.dev>
In-Reply-To: <185669.rc940584055@nixpkgs.nixlore.dev>
References: <185669@nixpkgs.nixlore.dev> <185669.rc940584055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185669#discussion_r940700189
X-GitHub-Login: gador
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

good idea, thanks! I added the importCheck and the redis server to the checks
