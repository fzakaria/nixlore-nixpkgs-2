From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: mark as broken
Date: Fri, 16 Apr 2021 16:37:23 +0000
Message-ID: <119637.rc614980293@nixpkgs.nixlore.dev>
In-Reply-To: <119637.rc614967656@nixpkgs.nixlore.dev>
References: <119637@nixpkgs.nixlore.dev> <119637.rc614967656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119637#discussion_r614980293
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -191,6 +191,6 @@ stdenv.mkDerivation rec {
>      platforms = platforms.x86_64;
>      # Hash mismatch on darwin:
>      # https://github.com/NixOS/nixpkgs/pull/105590#issuecomment-737120293
> -    broken = stdenv.isDarwin;
> +    broken = true; #stdenv.isDarwin;

Added both the commend incl. url and "||". Please tell me if this looks good to you now.
