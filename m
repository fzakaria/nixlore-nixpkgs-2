From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: optionally enable SDL2 frontend
Date: Fri, 10 Jun 2022 22:10:04 +0000
Message-ID: <177214.rc894917869@nixpkgs.nixlore.dev>
In-Reply-To: <177214.patch.5e8d7cb7569d@nixpkgs.nixlore.dev>
References: <177214@nixpkgs.nixlore.dev> <177214.patch.5e8d7cb7569d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177214#discussion_r894917869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -11,8 +15,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-Fp3BGCZYYdQCKXOLYsT4zzlibNRlbELZi26ofrbGGPQ=";
>    };
>  
> +  configureFlags = lib.optional enableSdl2 "--enable-sdl2";
>    nativeBuildInputs = [ autoreconfHook ];

```suggestion

  nativeBuildInputs = [ autoreconfHook ];
```
