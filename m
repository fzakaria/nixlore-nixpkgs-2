From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamehub: init at 0.16.3-2
Date: Sat, 18 Jun 2022 13:45:45 +0000
Message-ID: <158044.rc900912847@nixpkgs.nixlore.dev>
In-Reply-To: <158044.patch.e4c6c49cf740@nixpkgs.nixlore.dev>
References: <158044@nixpkgs.nixlore.dev> <158044.patch.e4c6c49cf740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158044#discussion_r900912847
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    libXtst
> +    sqlite
> +    webkitgtk
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://tkashkin.github.io/projects/gamehub";
> +    description = "All your games in one place";

```suggestion
    description = "Unified library for all your games";
```
