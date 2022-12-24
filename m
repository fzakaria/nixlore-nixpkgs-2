From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Sat, 24 Dec 2022 02:20:09 +0000
Message-ID: <207420.rc1056715703@nixpkgs.nixlore.dev>
In-Reply-To: <207420.r1229495719@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.r1229495719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1056715703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-admin-sortable2/1.nix b/pkgs/development/python-modules/django-admin-sortable2/1.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-asihedw0vT9pw1M2IGfV8ya+X3JvCKRAA7NZ2QHqE0k=";
> +  };
> +
> +  propagatedBuildInputs = [ django ];
> +
> +  checkPhase = ''
> +    cd example
> +    python manage.py test testapp

```suggestion
    ${python.interpreter} manage.py test testapp
```
