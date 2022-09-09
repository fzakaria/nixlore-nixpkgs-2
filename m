From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pizarra: init at 1.7.3
Date: Fri, 09 Sep 2022 08:47:46 +0000
Message-ID: <190190.rc966792390@nixpkgs.nixlore.dev>
In-Reply-To: <190190.patch.141b733bf0a3@nixpkgs.nixlore.dev>
References: <190190@nixpkgs.nixlore.dev> <190190.patch.141b733bf0a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190190#discussion_r966792390
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pizarra/default.nix b/pkgs/applications/graphics/pizarra/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      - Grids
> +    '';
> +    homepage = "https://pizarra.categulario.tk/en/";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [
> +      mglolenstine
> +    ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = platforms.unix;
```
