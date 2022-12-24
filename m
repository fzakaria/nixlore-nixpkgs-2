From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Sat, 24 Dec 2022 02:13:45 +0000
Message-ID: <207420.rc1056714957@nixpkgs.nixlore.dev>
In-Reply-To: <207420.patch.840fdc7c70e2@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.patch.840fdc7c70e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1056714957
X-GitHub-Login: SuperSandro2000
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

We can only add one version which is likely the newest.
