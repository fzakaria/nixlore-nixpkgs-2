From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-cachalot: init at 2.5.3
Date: Wed, 05 Jul 2023 00:05:56 +0000
Message-ID: <241299.rc1252418513@nixpkgs.nixlore.dev>
In-Reply-To: <241299.patch.8fb44a4928fb@nixpkgs.nixlore.dev>
References: <241299@nixpkgs.nixlore.dev> <241299.patch.8fb44a4928fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241299#discussion_r1252418513
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cachalot/default.nix b/pkgs/development/python-modules/django-cachalot/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python.interpreter} runtests.py
> +    runHook postCheck
> +  '';
> +
> +  DJANGO_SETTINGS_MODULE = "settings";

Redundant.

https://github.com/noripyt/django-cachalot/blob/master/runtests.py#L8

```suggestion
```
