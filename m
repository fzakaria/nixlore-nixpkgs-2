From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: format
Date: Sun, 08 Aug 2021 18:34:20 +0000
Message-ID: <133165.rc684812518@nixpkgs.nixlore.dev>
In-Reply-To: <133165.patch.bd59b72a3b56@nixpkgs.nixlore.dev>
References: <133165@nixpkgs.nixlore.dev> <133165.patch.bd59b72a3b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133165#discussion_r684812518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -70,4 +52,19 @@ in stdenv.mkDerivation rec {
> [...]
> +    '';
> +    homepage = "https://www.freetype.org/";
> +    license = licenses.gpl2Plus; # or the FreeType License (BSD + advertising clause)
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ ttuegel ];
> +  };
> +
>  }

```suggestion
  };
}
```
