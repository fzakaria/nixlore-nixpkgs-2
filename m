From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add desktopitems for some classic games
Date: Fri, 06 Aug 2021 07:05:51 +0000
Message-ID: <132826.rc683997910@nixpkgs.nixlore.dev>
In-Reply-To: <132826.patch.246ac3167d82@nixpkgs.nixlore.dev>
References: <132826@nixpkgs.nixlore.dev> <132826.patch.246ac3167d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132826#discussion_r683997910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
> @@ -55,6 +55,15 @@ let
> [...]
> +        exec = "gzdoom";
> +        desktopName = "GZDoom";
> +        categories = "Game;";
> +      })
> +    ];
> +
>      installPhase = ''
>        install -Dm755 gzdoom "$out/lib/gzdoom/gzdoom"

```suggestion
      runHook preInstall

      install -Dm755 gzdoom "$out/lib/gzdoom/gzdoom"
```
