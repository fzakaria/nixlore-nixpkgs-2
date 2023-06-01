From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-rest-swagger: init at 2.2.0
Date: Thu, 01 Jun 2023 19:01:22 +0000
Message-ID: <230886.rc1213560280@nixpkgs.nixlore.dev>
In-Reply-To: <230886.patch.10adcba2ebf9@nixpkgs.nixlore.dev>
References: <230886@nixpkgs.nixlore.dev> <230886.patch.10adcba2ebf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230886#discussion_r1213560280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-codec/default.nix b/pkgs/development/python-modules/openapi-codec/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    coreapi
> +  ];
> +
> +  nativeCheckInputs = [
> +    coverage
> +    pytest

Please try to use pytestCheckHook
