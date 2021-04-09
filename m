From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wdisplays: 1.0 -> 2021-04-03
Date: Fri, 09 Apr 2021 10:31:58 +0000
Message-ID: <118892.rc610521723@nixpkgs.nixlore.dev>
In-Reply-To: <118892.patch.569a030d2817@nixpkgs.nixlore.dev>
References: <118892@nixpkgs.nixlore.dev> <118892.patch.569a030d2817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118892#discussion_r610521723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wdisplays/default.nix b/pkgs/tools/graphics/wdisplays/default.nix
> @@ -1,36 +1,25 @@
> [...]
> -    })
> -  ];
> -
>    meta = with lib; {
>      description = "A graphical application for configuring displays in Wayland compositors";
> -    homepage = "https://github.com/cyclopsian/wdisplays";
> +    homepage = "https://github.com/luispabon/wdisplays";
>      maintainers = with lib.maintainers; [ lheckemann ma27 ];

```suggestion
    maintainers = with maintainers; [ lheckemann ma27 ];
```
