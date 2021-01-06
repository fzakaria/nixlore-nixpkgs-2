From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom: misc fixes
Date: Wed, 06 Jan 2021 01:28:40 +0000
Message-ID: <108530.rc552312776@nixpkgs.nixlore.dev>
In-Reply-To: <108530.rc552270842@nixpkgs.nixlore.dev>
References: <108530@nixpkgs.nixlore.dev> <108530.rc552270842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108530#discussion_r552312776
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/default.nix b/pkgs/applications/window-managers/picom/default.nix
> @@ -35,10 +35,10 @@ stdenv.mkDerivation rec {
>      libxdg_basedir
>    ];
>  
> -  NIX_CFLAGS_COMPILE = "-fno-strict-aliasing";
> +  mesonBuildType = "release";

The binary size itself decreased from 396k->394k (but the derivation size is slightly larger thanks to the manpages probably).
