From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-rest-swagger: init at 2.2.0
Date: Tue, 16 May 2023 05:55:00 +0000
Message-ID: <230886.rc1194647278@nixpkgs.nixlore.dev>
In-Reply-To: <230886.rc1190752565@nixpkgs.nixlore.dev>
References: <230886@nixpkgs.nixlore.dev> <230886.rc1190752565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230886#discussion_r1194647278
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rest-swagger/default.nix b/pkgs/development/python-modules/django-rest-swagger/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    coreapi
> +    openapi-codec
> +    simplejson
> +    django
> +    djangorestframework
> +  ];
> +
> +  # Test raises django.core.exceptions.ImproperlyConfigured

Fixed.
