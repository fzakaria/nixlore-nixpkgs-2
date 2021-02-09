From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: fix grub-kbdcomp
Date: Tue, 09 Feb 2021 16:04:06 +0000
Message-ID: <100078.rc573014779@nixpkgs.nixlore.dev>
In-Reply-To: <100078.rc569310764@nixpkgs.nixlore.dev>
References: <100078@nixpkgs.nixlore.dev> <100078.rc569310764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100078#discussion_r573014779
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -1,10 +1,12 @@
> [...]
>  , gettext, ncurses, libusb-compat-0_1, freetype, qemu, lvm2, unifont, pkg-config
>  , fuse # only needed for grub-mount
> +, runtimeShell
>  , zfs ? null
>  , efiSupport ? false
>  , zfsSupport ? false
>  , xenSupport ? false
> +, kbdcompSupport ? false, ckbcomp ? null

Resolved
