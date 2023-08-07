From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-bootstrap5: init at 23.3
Date: Mon, 07 Aug 2023 18:20:44 +0000
Message-ID: <247349.rc1286248465@nixpkgs.nixlore.dev>
In-Reply-To: <247349.patch.23a7e478ad41@nixpkgs.nixlore.dev>
References: <247349@nixpkgs.nixlore.dev> <247349.patch.23a7e478ad41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247349#discussion_r1286248465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-bootstrap5/default.nix b/pkgs/development/python-modules/django-bootstrap5/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    repo = "django-bootstrap5";
> +    rev = "v${version}";
> +    hash = "sha256-FIwDyZ5I/FSaEiQKRfanzAGij86u8y85Wal0B4TrI7c=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "\"Framework :: Django :: 4.2\"," ""

Do we require a new version of poetry-core or hatchling for this to work? Do we have this on staging-next already?
