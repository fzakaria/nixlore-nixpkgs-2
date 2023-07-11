From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-rapyd-modernauth: init at 0.0.4
Date: Tue, 11 Jul 2023 15:02:18 +0000
Message-ID: <237640.rc1259875715@nixpkgs.nixlore.dev>
In-Reply-To: <237640.patch.805ed91d7f87@nixpkgs.nixlore.dev>
References: <237640@nixpkgs.nixlore.dev> <237640.patch.805ed91d7f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237640#discussion_r1259875715
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
thats no longer true
