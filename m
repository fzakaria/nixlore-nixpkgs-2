From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable EFI_ZBOOT for generic compression support
Date: Wed, 03 Jul 2024 21:08:49 +0000
Message-ID: <239721.rc1664808256@nixpkgs.nixlore.dev>
In-Reply-To: <239721.rc1664658556@nixpkgs.nixlore.dev>
References: <239721@nixpkgs.nixlore.dev> <239721.rc1664658556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239721#discussion_r1664808256
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1051,6 +1051,8 @@ let
>        EFI_STUB            = yes; # EFI bootloader in the bzImage itself
>        EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER =
>            whenOlder "6.2" (whenAtLeast "5.8" yes); # initrd kernel parameter for EFI
> +       # Generic compression support for EFI payloads

Added a comment. Thanks!
