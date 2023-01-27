From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecwolf: replace `fetchurl` with `fetchFromBitbucket` & 1.3.3 -> 1.4.0
Date: Fri, 27 Jan 2023 00:56:16 +0000
Message-ID: <211602.rc1088484784@nixpkgs.nixlore.dev>
In-Reply-To: <211602.rc1086152074@nixpkgs.nixlore.dev>
References: <211602@nixpkgs.nixlore.dev> <211602.rc1086152074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211602#discussion_r1088484784
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ecwolf/default.nix b/pkgs/games/ecwolf/default.nix
> @@ -1,16 +1,32 @@
> [...]
> +, pkg-config
> +, zlib
> +, bzip2
> +, libjpeg
> +, SDL2
> +, SDL2_net
> +, SDL2_mixer
> +, gtk2

I just submitted #212871 which addresses this issue.
