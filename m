From: "birlorg" <birlorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spiped: 1.5.0 -> 1.6.1
Date: Sat, 08 May 2021 22:26:56 +0000
Message-ID: <122237.rc628803696@nixpkgs.nixlore.dev>
In-Reply-To: <122237.rc628802923@nixpkgs.nixlore.dev>
References: <122237@nixpkgs.nixlore.dev> <122237.rc628802923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122237#discussion_r628803696
X-GitHub-Login: birlorg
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

You are correct, Sorry.  I have it working locally, but I don't have a way to push from my nixos machine into Github land, so I'm editing the file directly in the Github UI, which is less than ideal, and leads to these typos like this.  I guess I should have copy/pasted the entire file, instead of trying to surgically edit.

It appears to squash commits, requires me to be able to push from a local git clone, which I'm unable to do.  Unless you know of a way to do it in the GitHub Web UI?

Anyways, this latest commit puts back the '';
