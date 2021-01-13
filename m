From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuse: init at 0.8
Date: Wed, 13 Jan 2021 16:01:00 +0000
Message-ID: <109064.rc556638684@nixpkgs.nixlore.dev>
In-Reply-To: <109064.rc556123083@nixpkgs.nixlore.dev>
References: <109064@nixpkgs.nixlore.dev> <109064.rc556123083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109064#discussion_r556638684
X-GitHub-Login: iblech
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

Thanks, fixed :-)
