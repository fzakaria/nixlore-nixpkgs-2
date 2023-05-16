From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-rest-swagger: init at 2.2.0
Date: Tue, 16 May 2023 07:28:52 +0000
Message-ID: <230886.rc1194732675@nixpkgs.nixlore.dev>
In-Reply-To: <230886.patch.10adcba2ebf9@nixpkgs.nixlore.dev>
References: <230886@nixpkgs.nixlore.dev> <230886.patch.10adcba2ebf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230886#discussion_r1194732675
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-codec/default.nix b/pkgs/development/python-modules/openapi-codec/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    coreapi
> +  ];
> +
> +  nativeCheckInputs = [
> +    coverage

Can you try to remove coverage test with a patch to setup.py or similar? We usually skip those
