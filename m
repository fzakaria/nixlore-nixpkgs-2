From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable EFI_ZBOOT for generic compression support
Date: Sun, 25 Jun 2023 10:58:34 +0000
Message-ID: <239721.rc1241134568@nixpkgs.nixlore.dev>
In-Reply-To: <239721.patch.d5c83b4a42ce@nixpkgs.nixlore.dev>
References: <239721@nixpkgs.nixlore.dev> <239721.patch.d5c83b4a42ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239721#discussion_r1241134568
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -891,7 +891,8 @@ let
>  
>        EFI_STUB            = yes; # EFI bootloader in the bzImage itself
>        EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER =
> -          whenOlder "6.2" (whenAtLeast "5.8" yes); # initrd kernel parameter for EFI
> +        whenOlder "6.2" (whenAtLeast "5.8" yes); # initrd kernel parameter for EFI

will get rid of this change
