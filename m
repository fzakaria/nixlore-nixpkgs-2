From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Thu, 06 Apr 2023 00:32:15 +0000
Message-ID: <222633.rc1159175082@nixpkgs.nixlore.dev>
In-Reply-To: <222633.rc1156561198@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.rc1156561198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1159175082
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +, git
> +, glew
> +, SDL2
> +, zlib
> +, minizip
> +, libjpeg
> +, curl
> +, lua5_4

@teto , I noticed that when passing in `lua`, I had to use specify `pkgsi686Linux.lua5_4` in order to build the 32-bit version (which most people play) with `pkgs.callPackage_i686`.
