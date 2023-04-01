From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 01 Apr 2023 22:47:21 +0000
Message-ID: <224248.rc1155192338@nixpkgs.nixlore.dev>
In-Reply-To: <224248.patch.8c0bb7730ea7@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.patch.8c0bb7730ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1155192338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +   version = "1.1.0";
> +
> +   src = fetchzip {
> +     url = "https://downloads.sourceforge.net/project/hexahop/1.1.0/hex-a-hop-1.1.0.tar.gz";
> +     sha256 = "sha256-fBSvNtgNR0aNofbvoYpM1e8ww4ARlXIvrQUvJqVGLlY=";
> +   };
> +
> +   buildInputs = [ SDL SDL_mixer SDL_ttf copyDesktopItems ];

copyDesktopItems goes to nativeBuildInputs
