From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Fri, 20 Aug 2021 11:19:24 +0000
Message-ID: <93883.rc692868812@nixpkgs.nixlore.dev>
In-Reply-To: <93883.patch.9406644353ef@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev> <93883.patch.9406644353ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#discussion_r692868812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -36,11 +36,31 @@ let
>      meta.platforms = R.meta.platforms;
>      meta.hydraPlatforms = hydraPlatforms;
>      meta.broken = broken;
> -  });
> +    });

```suggestion
  });
```
