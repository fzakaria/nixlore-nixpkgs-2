From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-two-factor-auth: init at 1.15.1
Date: Wed, 12 Apr 2023 19:25:09 +0000
Message-ID: <225770.rc1164552062@nixpkgs.nixlore.dev>
In-Reply-To: <225770.patch.a602da1b8922@nixpkgs.nixlore.dev>
References: <225770@nixpkgs.nixlore.dev> <225770.patch.a602da1b8922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225770#discussion_r1164552062
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-two-factor-auth/default.nix b/pkgs/development/python-modules/django-two-factor-auth/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  propagatedBuildInputs = [
> +    django
> +    django-formtools
> +    django-otp
> +    django-phonenumber-field
> +    qrcode
> +  ];
> +

The [`extras_require`](https://github.com/jazzband/django-two-factor-auth/blob/master/setup.py#L21-L27) should be added by `passthru.optional-dependencies`.
