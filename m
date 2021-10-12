From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: 2.0.14 -> 2.0.16
Date: Tue, 12 Oct 2021 19:20:49 +0000
Message-ID: <133597.rc727424460@nixpkgs.nixlore.dev>
In-Reply-To: <133597.rc727381523@nixpkgs.nixlore.dev>
References: <133597@nixpkgs.nixlore.dev> <133597.rc727381523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133597#discussion_r727424460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
> @@ -60,8 +64,10 @@ stdenv.mkDerivation rec {
>      ++ optionals x11Support [ libX11 xorgproto ];
>  
>    dlopenBuildInputs = [ ]
> -    ++ optionals  alsaSupport [ alsa-lib audiofile ]
> +    ++ optionals alsaSupport [ alsa-lib audiofile ]

I don't really care about line tidy and all nix formatter remove it anyway.
