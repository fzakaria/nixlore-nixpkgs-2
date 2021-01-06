From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom: misc fixes
Date: Wed, 06 Jan 2021 01:27:12 +0000
Message-ID: <108530.rc552312388@nixpkgs.nixlore.dev>
In-Reply-To: <108530.rc552270842@nixpkgs.nixlore.dev>
References: <108530@nixpkgs.nixlore.dev> <108530.rc552270842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108530#discussion_r552312388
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

FYI, diff in derivation size is quite small. I failed at copy and paste in OP :facepalm: .
