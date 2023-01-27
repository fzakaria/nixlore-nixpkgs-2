From: "LaszloGombos" <LaszloGombos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Fri, 27 Jan 2023 15:10:31 +0000
Message-ID: <210075.rc1089071571@nixpkgs.nixlore.dev>
In-Reply-To: <210075.rc1088543271@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev> <210075.rc1088543271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#discussion_r1089071571
X-GitHub-Login: LaszloGombos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +, findutils
> +, glibc
> +, gnugrep
> +, gnused
> +, gnutar
> +, gzip
> +, kbd
> +, lvm2

Would the "--sysroot" dracut command line argument be helpful here ? 

https://github.com/dracutdevs/dracut/blob/master/docs/README.cross
