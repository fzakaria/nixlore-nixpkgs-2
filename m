From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pizarra: init at 1.7.3
Date: Fri, 09 Sep 2022 08:47:21 +0000
Message-ID: <190190.rc966791967@nixpkgs.nixlore.dev>
In-Reply-To: <190190.patch.141b733bf0a3@nixpkgs.nixlore.dev>
References: <190190@nixpkgs.nixlore.dev> <190190.patch.141b733bf0a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190190#discussion_r966791967
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pizarra/default.nix b/pkgs/applications/graphics/pizarra/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      - Rectangle
> +      - Ellipse
> +      - Line
> +      - Text
> +      - Grids
> +    '';
> +    homepage = "https://pizarra.categulario.tk/en/";
> +    license = lib.licenses.gpl2Plus;

```suggestion
    license = licenses.gpl2Plus;
```
