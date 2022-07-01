From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Fri, 01 Jul 2022 19:57:38 +0000
Message-ID: <177735.rc912221907@nixpkgs.nixlore.dev>
In-Reply-To: <177735.patch.424961519ae4@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.patch.424961519ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r912221907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-celery-beat/default.nix b/pkgs/development/python-modules/django-celery-beat/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    django-timezone-field
> +    tzdata
> +  ];
> +
> +  checkInputs = [
> +    ephem
> +    pytest-timeout
> +    pytest

```suggestion
```
Included in pytestCheckHook
