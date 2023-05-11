From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-rest-swagger: init at 2.2.0
Date: Thu, 11 May 2023 07:31:22 +0000
Message-ID: <230886.rc1190749507@nixpkgs.nixlore.dev>
In-Reply-To: <230886.patch.10adcba2ebf9@nixpkgs.nixlore.dev>
References: <230886@nixpkgs.nixlore.dev> <230886.patch.10adcba2ebf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230886#discussion_r1190749507
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-codec/default.nix b/pkgs/development/python-modules/openapi-codec/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = [
> +  ];
> +
> +  propagatedBuildInputs = [
> +    coreapi
> +  ];
> +
> +  pythonImportsCheck = [ "openapi_codec" ];

Is it possible to run these tests too? https://github.com/core-api/python-openapi-codec/blob/master/runtests
