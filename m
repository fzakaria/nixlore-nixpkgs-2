From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] runescape: init at 2.2.9
Date: Thu, 23 Sep 2021 19:26:22 +0000
Message-ID: <139193.rc715089810@nixpkgs.nixlore.dev>
In-Reply-To: <139193.patch.c3a65628794a@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev> <139193.patch.c3a65628794a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193#discussion_r715089810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape3/default.nix b/pkgs/games/runescape3/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +      libGL.out
> +      SDL2.out
> +      xorg_sys_opengl.out
> +      openssl.out
> +      zlib.out
> +    ];
> +
> +    unpackPhase = "true";

```suggestion
    dontUnpack = true;
```
