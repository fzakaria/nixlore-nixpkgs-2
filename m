From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spiped: 1.5.0 -> 1.6.1
Date: Sat, 08 May 2021 22:18:48 +0000
Message-ID: <122237.rc628802965@nixpkgs.nixlore.dev>
In-Reply-To: <122237.rc628802923@nixpkgs.nixlore.dev>
References: <122237@nixpkgs.nixlore.dev> <122237.rc628802923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122237#discussion_r628802965
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/spiped/default.nix b/pkgs/tools/networking/spiped/default.nix
> @@ -2,33 +2,30 @@
> [...]
> -      --replace ">/dev/stderr" ">stderr.log" \
>        --replace "2>/dev/null" "2>stderr.log"
>  
> -    substituteInPlace POSIX/posix-cflags.sh  \
> -      --replace "rm" "${coreutils}/bin/rm"   \
> -      --replace ">/dev/stderr" ">stderr.log" \
> -      --replace "2>/dev/null" "2>stderr.log"
> -  '';

Also, after you fix this it would be great if you could squash the commits into 1 commit.
