From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.pygobject-stubs: init at 2.8.0
Date: Thu, 17 Aug 2023 06:59:22 +0000
Message-ID: <249663.rc1296758974@nixpkgs.nixlore.dev>
In-Reply-To: <249663.patch.8b84d90d84c6@nixpkgs.nixlore.dev>
References: <249663@nixpkgs.nixlore.dev> <249663.patch.8b84d90d84c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249663#discussion_r1296758974
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      black
> +      codespell
> +      isort
> +      mypy
> +      pre-commit
> +      pygobject3
> +    ];
> +  };

Not needed. `dev` requirements are not runtime dependencies.

```suggestion
```
