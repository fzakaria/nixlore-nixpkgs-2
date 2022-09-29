From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Thu, 29 Sep 2022 13:17:11 +0000
Message-ID: <191532.rc983531136@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc983453908@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc983453908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r983531136
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    django-webpack-loader
> +    django_treebeard
> +    djangorestframework
> +    drf-writable-nested
> +    gunicorn
> +    icalendar
> +    jinja2
> +    ldap

Removed the attribute since `django-auth-ldap` already propagates that input.
