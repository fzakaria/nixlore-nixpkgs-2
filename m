From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-rapyd-modernauth: init at 0.0.4
Date: Wed, 14 Jun 2023 13:08:12 +0000
Message-ID: <237640.rc1229593283@nixpkgs.nixlore.dev>
In-Reply-To: <237640.patch.805ed91d7f87@nixpkgs.nixlore.dev>
References: <237640@nixpkgs.nixlore.dev> <237640.patch.805ed91d7f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237640#discussion_r1229593283
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2807,6 +2807,8 @@ self: super: with self; {
>  
>    djangoql = callPackage ../development/python-modules/djangoql { };
>  
> +  django-rapyd-modernauth = callPackage ../development/python-modules/django-rapyd-modernauth { };
> +
>    django-ranged-response = callPackage ../development/python-modules/django-ranged-response { };

These two need to be swapped.
