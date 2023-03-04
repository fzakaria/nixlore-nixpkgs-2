From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 21.09.20 -> 22.12.21
Date: Sat, 04 Mar 2023 09:26:52 +0000
Message-ID: <219398.rc1125426239@nixpkgs.nixlore.dev>
In-Reply-To: <219398.rc1125115517@nixpkgs.nixlore.dev>
References: <219398@nixpkgs.nixlore.dev> <219398.rc1125115517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219398#discussion_r1125426239
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -45,14 +48,12 @@ mkDerivation rec {
>      qtwebsockets
>      qtquickcontrols2
>      qtgraphicaleffects
> +    fftw
>    ];
>  
>    env.NIX_CFLAGS_COMPILE = "-I${mlt.dev}/include/mlt++ -I${mlt.dev}/include/mlt";

sorry, I meant the CFLAGS line and not fftw. Github point-and-click fooled me.
