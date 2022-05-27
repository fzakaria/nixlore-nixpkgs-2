From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-model-utils: init at 4.2.0
Date: Fri, 27 May 2022 22:53:51 +0000
Message-ID: <175019.rc884020557@nixpkgs.nixlore.dev>
In-Reply-To: <175019.patch.c00eb4b82963@nixpkgs.nixlore.dev>
References: <175019@nixpkgs.nixlore.dev> <175019.patch.c00eb4b82963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175019#discussion_r884020557
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-model-utils/default.nix b/pkgs/development/python-modules/django-model-utils/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pytest-django
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "model_utils" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jazzband/django-model-utils";

Opinionated suggestion

```suggestion
    homepage = "https://django-model-utils.readthedocs.io/";
```
