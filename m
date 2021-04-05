From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamehub: init at 0.16.0-1
Date: Mon, 05 Apr 2021 04:14:01 +0000
Message-ID: <99957.rc606909825@nixpkgs.nixlore.dev>
In-Reply-To: <99957.patch.6c724ad4a4b3@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev> <99957.patch.6c724ad4a4b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957#discussion_r606909825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    libmanette
> +    libXtst
> +  ];
> +
> +  meta = with lib; {
> +    description = "All your games in one place";
> +    homepage = "https://tkashkin.tk/projects/gamehub/";
> +    mantainers = with mantainers; [ pasqui23 ];

```suggestion
    mantainers = with maintainers; [ pasqui23 ];
```
