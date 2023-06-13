From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironwail: init at 0.7.0
Date: Tue, 13 Jun 2023 10:28:26 +0000
Message-ID: <237506.rc1227898621@nixpkgs.nixlore.dev>
In-Reply-To: <237506.patch.d6843dc8c3cd@nixpkgs.nixlore.dev>
References: <237506@nixpkgs.nixlore.dev> <237506.patch.d6843dc8c3cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237506#discussion_r1227898621
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ironwail/default.nix b/pkgs/games/ironwail/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +      switching to installed mods.
> +      It also include various visual features as well as improved limits for playing
> +      larger levels with less performance impacts.
> +    '';
> +
> +    license = lib.licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ necrophcodr ];

```suggestion
    platforms = lib.platforms.linux;
    maintainers = [ lib.maintainers.necrophcodr ];
```
