From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-rapyd-modernauth: init at 0.0.4
Date: Wed, 14 Jun 2023 12:12:45 +0000
Message-ID: <237640.rc1229508053@nixpkgs.nixlore.dev>
In-Reply-To: <237640.patch.805ed91d7f87@nixpkgs.nixlore.dev>
References: <237640@nixpkgs.nixlore.dev> <237640.patch.805ed91d7f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237640#discussion_r1229508053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rapyd-modernauth/default.nix b/pkgs/development/python-modules/django-rapyd-modernauth/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    meta = with lib; {
> +        description = "A Django application that provides a custom User model where the username is the email address.";
> +        homepage = "https://github.com/karthicraghupathi/django_rapyd_modernauth";
> +        license = licenses.afl20;
> +        maintainers = [ maintainers.greg ];
> +    };
> +
> +    doCheck = false;

Why are tests disabled? We want to run them.
