From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Sun, 25 Dec 2022 13:55:38 +0000
Message-ID: <207420.rc1056957198@nixpkgs.nixlore.dev>
In-Reply-To: <207420.rc1056714957@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.rc1056714957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1056957198
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2469,6 +2469,10 @@ self: super: with self; {
>    # Current latest
>    django_4 = callPackage ../development/python-modules/django/4.nix { };
>  
> +  django-admin-sortable2_1 = callPackage ../development/python-modules/django-admin-sortable2/1.nix { };
> +
> +  django-admin-sortable2_2 = callPackage ../development/python-modules/django-admin-sortable2/2.nix { };

I initially packaged both because I was interested in using it with Django 3 and I thought I might as well package the latest version. ;) I guess I can just use a package override in my project.
