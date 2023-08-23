From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix paths and disable start-stop-daemon
Date: Wed, 23 Aug 2023 00:07:42 +0000
Message-ID: <249311.rc1302313254@nixpkgs.nixlore.dev>
In-Reply-To: <249311.rc1302281101@nixpkgs.nixlore.dev>
References: <249311@nixpkgs.nixlore.dev> <249311.rc1302281101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249311#discussion_r1302313254
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/dpkg/default.nix b/pkgs/tools/package-management/dpkg/default.nix
> @@ -1,5 +1,19 @@
> [...]
> +, zstd
> +, libmd
> +, makeWrapper
> +, coreutils
> +, autoreconfHook
> +, pkg-config
> +, diffutils
> +, glibc

Another day, another Darwin quirk to be fixed.
It deserves another issue.
