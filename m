From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdarsec: init at 0.4.1
Date: Fri, 27 Nov 2020 19:09:45 +0000
Message-ID: <100351.rc531736456@nixpkgs.nixlore.dev>
In-Reply-To: <100351.patch.2e5ce8930cf1@nixpkgs.nixlore.dev>
References: <100351@nixpkgs.nixlore.dev> <100351.patch.2e5ce8930cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100351#discussion_r531736456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agdarsec/default.nix b/pkgs/development/libraries/agda/agdarsec/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;
> +    description = "Total Parser Combinators in Agda";
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms = stdenv.lib.platforms.unix;
> +    maintainers = with maintainers; [ turion ];
> +  };

```suggestion
  meta = with stdenv.lib; {
    inherit (src.meta) homepage;
    description = "Total Parser Combinators in Agda";
    license = licenses.gpl3;
    platforms = platforms.unix;
    maintainers = with maintainers; [ turion ];
  };
```
