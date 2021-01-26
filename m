From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Tue, 26 Jan 2021 21:02:58 +0000
Message-ID: <110873.rc564830920@nixpkgs.nixlore.dev>
In-Reply-To: <110873@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r564830920
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -146,7 +146,8 @@ let
>          done
>  
>          # Remove tests because they add a runtime dependency on gcc
> -        rm -rf $out/share/zfs/zfs-tests
> +        # TODO(mindavi): Should we optionally remove these? How does that work?
> +        #rm -rf $out/share/zfs/zfs-tests

Just put them in a different output.
