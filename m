From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakespasm: add SDL2 support; add Darwin support
Date: Sun, 12 Sep 2021 12:35:22 +0000
Message-ID: <128669.rc706831271@nixpkgs.nixlore.dev>
In-Reply-To: <128669.patch.6ab2033765f4@nixpkgs.nixlore.dev>
References: <128669@nixpkgs.nixlore.dev> <128669.patch.6ab2033765f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128669#discussion_r706831271
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -47,7 +98,9 @@ stdenv.mkDerivation rec {
> [...]
>      '';
>  
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ m3tti ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = with maintainers; [ mikroskeem m3tti ];
>    };
> +} // lib.optionalAttrs stdenv.isDarwin {

Unused leftover
