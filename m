From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuse: init at 0.8
Date: Tue, 12 Jan 2021 21:59:20 +0000
Message-ID: <109064.rc556123083@nixpkgs.nixlore.dev>
In-Reply-To: <109064.patch.d33cb80508f6@nixpkgs.nixlore.dev>
References: <109064@nixpkgs.nixlore.dev> <109064.patch.d33cb80508f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109064#discussion_r556123083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/abuse/default.nix b/pkgs/games/abuse/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    description = "Side-scroller action game that pits you against ruthless alien killers";
> +    homepage    = "http://abuse.zoy.org/";
> +    license     = with licenses; [ publicDomain gpl2Plus wtfpl unfree ];
> +    # Most of abuse is free, however the creator of its sfx and music only gave
> +    # Debian permission to redistribute the files.
> +    maintainers = with maintainers; [ iblech ];
> +    platforms   = platforms.unix;
> +    broken      = stdenv.hostPlatform.isDarwin;

```suggestion
    broken      = stdenv.isDarwin;
```
