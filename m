From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-model-utils: init at 4.2.0
Date: Sat, 28 May 2022 00:35:05 +0000
Message-ID: <175019.rc884041171@nixpkgs.nixlore.dev>
In-Reply-To: <175019.rc884020557@nixpkgs.nixlore.dev>
References: <175019@nixpkgs.nixlore.dev> <175019.rc884020557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175019#discussion_r884041171
X-GitHub-Login: SuperSandro2000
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

I don't wanna click through their docs page to hopefully find the source link.
