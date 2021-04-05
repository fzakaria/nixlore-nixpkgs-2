From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fltk1{3,4}: refactor
Date: Mon, 05 Apr 2021 19:44:55 +0000
Message-ID: <89929.rc607290795@nixpkgs.nixlore.dev>
In-Reply-To: <89929@nixpkgs.nixlore.dev>
References: <89929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89929#discussion_r607290795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/generic.nix b/pkgs/development/libraries/fltk/generic.nix
> @@ -0,0 +1,115 @@
> [...]
> +      cp "$example" $out/bin/"$binname"
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "A C++ cross-platform lightweight GUI library";
> +    homepage = "https://www.fltk.org";
> +    platforms = with platforms; linux ++ darwin;

```suggestion
    platforms = platforms.unix;
```
