From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-rest-swagger: init at 2.2.0
Date: Tue, 16 May 2023 07:54:55 +0000
Message-ID: <230886.rc1194763412@nixpkgs.nixlore.dev>
In-Reply-To: <230886.rc1194732675@nixpkgs.nixlore.dev>
References: <230886@nixpkgs.nixlore.dev> <230886.rc1194732675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230886#discussion_r1194763412
X-GitHub-Login: s1341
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

It's not trivial to rip out the coverage with a small patch, as https://github.com/core-api/python-openapi-codec/blob/master/runtests uses it a bunch. I can patch it out, but it's a relatively big patch. Should I do so?
