From: "LaszloGombos" <LaszloGombos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Fri, 27 Jan 2023 02:52:45 +0000
Message-ID: <210075.rc1088543271@nixpkgs.nixlore.dev>
In-Reply-To: <210075.patch.6d8b8438fdbb@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev> <210075.patch.6d8b8438fdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#discussion_r1088543271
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

Some of these are optional dependencies.

Sorry for the drive by comment. I work on dracut upstream.

As an example lvm2 is only needed by dracut if the host system is actually booting from lvm2 manage storage as an example.

If there is interest (and someone helps me with .nix files), I can help discuss and remove some of these dependencies. 

Even systemd is an optional dependency.
