From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.13.0 -> 1.14.0
Date: Mon, 24 Apr 2023 20:43:54 +0000
Message-ID: <228011.rc1175764469@nixpkgs.nixlore.dev>
In-Reply-To: <228011.patch.7ab531a186a6@nixpkgs.nixlore.dev>
References: <228011@nixpkgs.nixlore.dev> <228011.patch.7ab531a186a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228011#discussion_r1175764469
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -74,6 +70,18 @@ let
> [...]
> +        version = "0.5.0";
> +        src = fetchFromGitHub {
> +          owner = "johnthagen";
> +          repo = "django-rest-framework-guardian2";
> +          rev = "v${version}";
> +          hash = "sha256-aW20xEmVTAgwayWMJsabmyKNW65NftJyQANtT6JV74U=";
> +        };
> +      });

Properly package that up as `djangorestframework-guardian2`.

https://github.com/johnthagen/django-rest-framework-guardian2/blob/master/setup.cfg#L24
