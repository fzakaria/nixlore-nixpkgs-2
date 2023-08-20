From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] etlegacy: fix and refactor
Date: Sun, 20 Aug 2023 16:02:47 +0000
Message-ID: <250249.rc1299399954@nixpkgs.nixlore.dev>
In-Reply-To: <250249.rc1299339386@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev> <250249.rc1299339386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249#discussion_r1299399954
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -1,138 +1,134 @@
> [...]
> -    if [ "$1" = "describe" ]; then
> -      echo "${version}"
> -    fi
> -  '';
> -  mainProgram =
> -    if stdenv.hostPlatform.system == "i686-linux"
> -    then "etl.i386"
> -    else "etl.x86_64";

Fair enough, going to leave the `.<arch>` in the next iteration and use their desktop file.
