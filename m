From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Sat, 28 Nov 2020 02:47:58 +0000
Message-ID: <93883.rc531825354@nixpkgs.nixlore.dev>
In-Reply-To: <93883.patch.9406644353ef@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev> <93883.patch.9406644353ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#discussion_r531825354
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -36,11 +36,31 @@ let
> [...]
>      meta.hydraPlatforms = hydraPlatforms;
>      meta.broken = broken;
> -  });
> +    });
>  
>    # Templates for generating Bioconductor and CRAN packages
>    # from the name, version, sha256, and optional per-package arguments above
>    #

Now that github packages are supported, imho this comment and `/doc/languages-frameworks/r.section.md` should be updated appropriately.
