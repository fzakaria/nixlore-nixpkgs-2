From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-ninja: init at 0.22.2
Date: Fri, 15 Sep 2023 01:12:24 +0000
Message-ID: <255088.rc1326671218@nixpkgs.nixlore.dev>
In-Reply-To: <255088.patch.e3a6b0c4eb15@nixpkgs.nixlore.dev>
References: <255088@nixpkgs.nixlore.dev> <255088.patch.e3a6b0c4eb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255088#discussion_r1326671218
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ninja/default.nix b/pkgs/development/python-modules/django-ninja/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pytest-asyncio
> +    pytest-django
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/vitalik/django-ninja/releases/tag/v${version}";
> +    description = "Web framework for building APIs with Django and Python type hints.";

```suggestion
    description = "Web framework for building APIs with Django and Python type hints";
```
Please remove the trailing period.
