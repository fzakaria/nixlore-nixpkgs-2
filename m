From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Thu, 22 Jan 2026 12:01:43 +0000
Message-ID: <171666.rc2716616497@nixpkgs.nixlore.dev>
In-Reply-To: <171666.patch.772becb11f41@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev> <171666.patch.772becb11f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#discussion_r2716616497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -65,8 +65,8 @@ in stdenv.mkDerivation rec {
>      '' + (if isFuse3 then ''
>        # The configure phase will delete these files (temporary workaround for
>        # ./fuse3-install_man.patch)
> -      install -D -m444 doc/fusermount3.1 $out/share/man/man1/fusermount3.1
> -      install -D -m444 doc/mount.fuse3.8 $out/share/man/man8/mount.fuse3.8
> +      install -D -m444 doc/fusermount3.1 $man/share/man/man1/fusermount3.1
> +      install -D -m444 doc/mount.fuse3.8 $man/share/man/man8/mount.fuse3.8

Not needed anymore, and package has already multiple outputs in branch master.
