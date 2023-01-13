From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlfmt: init at 1.0.0
Date: Fri, 13 Jan 2023 11:13:11 +0000
Message-ID: <210163.rc1069264701@nixpkgs.nixlore.dev>
In-Reply-To: <210163.patch.04bbb6fb78fb@nixpkgs.nixlore.dev>
References: <210163@nixpkgs.nixlore.dev> <210163.patch.04bbb6fb78fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210163#discussion_r1069264701
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/smlfmt/default.nix b/pkgs/development/tools/smlfmt/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      Supports SML source files (.sml, .sig, .fun, etc.) as well as MLBasis
> +      compilation files (.mlb) using MLton conventions, including MLBasis path
> +      maps.
> +    '';
> +
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ munksgaard ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = mlton.meta.platforms;
```
