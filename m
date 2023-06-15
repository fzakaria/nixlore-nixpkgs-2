From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-rapyd-modernauth: init at 0.0.4
Date: Thu, 15 Jun 2023 09:24:00 +0000
Message-ID: <237640.rc1230719472@nixpkgs.nixlore.dev>
In-Reply-To: <237640.rc1229508053@nixpkgs.nixlore.dev>
References: <237640@nixpkgs.nixlore.dev> <237640.rc1229508053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237640#discussion_r1230719472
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

Can we fetch from github instead?
