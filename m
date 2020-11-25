From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: 1.1 -> 1.2
Date: Wed, 25 Nov 2020 02:14:41 +0000
Message-ID: <102407.rc530063319@nixpkgs.nixlore.dev>
In-Reply-To: <102407.patch.df4de2fcc469@nixpkgs.nixlore.dev>
References: <102407@nixpkgs.nixlore.dev> <102407.patch.df4de2fcc469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102407#discussion_r530063319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -1,44 +1,41 @@
> [...]
> -      sha256 = "01vxxl94583ixswzmi4caz8dk64r56pn3zxh7v63zml60yfvxbvp";
> +      sha256 = "1f98whk0v45jgwcsbdsb1qfambvrnbbgwq0w28kjz4278hinwzq6";
>        name   = dir;
>      })
>    ];
>  
> -  nativeBuildInputs = [ cmake gettext libtool pkgconfig makeWrapper ];
> +  nativeBuildInputs = [ cmake pkgconfig makeWrapper ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config makeWrapper ];
```
