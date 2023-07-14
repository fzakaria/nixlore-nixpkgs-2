From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-rapyd-modernauth: init at 0.0.4
Date: Fri, 14 Jul 2023 16:36:27 +0000
Message-ID: <237640.rc1263927786@nixpkgs.nixlore.dev>
In-Reply-To: <237640.rc1259875715@nixpkgs.nixlore.dev>
References: <237640@nixpkgs.nixlore.dev> <237640.rc1259875715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237640#discussion_r1263927786
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rapyd-modernauth/default.nix b/pkgs/development/python-modules/django-rapyd-modernauth/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "karthicraghupathi";
> +    repo = "django_rapyd_modernauth";
> +    rev = "v${version}";
> +    hash = "sha256-9IIW6Xsaj2+/SR2CIX4fnUHlAehmLulpBAC7YB3ZrZE=";
> +  };
> +
> +  # Tests are not part of the released package, so we cannot run them
> +  doCheck = true;

Indeed, removed.
