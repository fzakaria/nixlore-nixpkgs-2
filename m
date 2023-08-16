From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pkg-about: init at 1.0.8
Date: Wed, 16 Aug 2023 14:44:07 +0000
Message-ID: <249527.rc1296027306@nixpkgs.nixlore.dev>
In-Reply-To: <249527.patch.b0e96863dc12@nixpkgs.nixlore.dev>
References: <249527@nixpkgs.nixlore.dev> <249527.patch.b0e96863dc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249527#discussion_r1296027306
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkg-about/default.nix b/pkgs/development/python-modules/pkg-about/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    packaging
> +    setuptools
> +    tomli
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python metadata sharing at runtime";
> +    homepage = "https://github.com/karpierz/pkg_about/";

```suggestion
    homepage = "https://github.com/karpierz/pkg_about/";
    changelog = "https://github.com/karpierz/pkg_about/blob/${version}/CHANGES.rst";
```
