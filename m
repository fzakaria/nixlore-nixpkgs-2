From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add `extraEntries` and `extraFiles` options
Date: Sun, 19 Dec 2021 08:55:14 +0000
Message-ID: <150408.rc771918026@nixpkgs.nixlore.dev>
In-Reply-To: <150408.rc771915746@nixpkgs.nixlore.dev>
References: <150408@nixpkgs.nixlore.dev> <150408.rc771915746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150408#discussion_r771918026
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -148,15 +232,61 @@ in {
> [...]
>      boot.loader.grub.enable = mkDefault false;
>  
>      boot.loader.supportsInitrdSecrets = true;
>  
> +    boot.loader.systemd-boot.extraFiles = mkMerge [
> +      # TODO: This is hard-coded to use the 64-bit EFI app, but it could probably
> +      # be updated to use the 32-bit EFI app on 32-bit systems.  The 32-bit EFI
> +      # app filename is BOOTIA32.efi.

yup, did see it. was merely a suggestion for if you felt like addressing that one too while you're at it. :)
