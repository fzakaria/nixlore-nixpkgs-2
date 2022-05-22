From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mons: migrate to resholve.mkDerivation
Date: Sun, 22 May 2022 20:39:14 +0000
Message-ID: <174039.rc878922769@nixpkgs.nixlore.dev>
In-Reply-To: <174039.patch.56dd7b9b1c55@nixpkgs.nixlore.dev>
References: <174039@nixpkgs.nixlore.dev> <174039.patch.56dd7b9b1c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174039#discussion_r878922769
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mons/default.nix b/pkgs/tools/misc/mons/default.nix
> @@ -33,5 +72,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/Ventto/mons.git";
>      license = licenses.mit;
>      maintainers = with maintainers; [ mschneider thiagokokada ];
> +    platforms = platforms.unix;

Technically it is Linux only for some features (like the daemon), but it should work in any Unix platform where X.org+Xrandr is available.
