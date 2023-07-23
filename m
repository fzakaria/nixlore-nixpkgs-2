From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sun, 23 Jul 2023 14:13:30 +0000
Message-ID: <244907.rc1271455240@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.67f46c173ecd@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.67f46c173ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271455240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.md b/nixos/modules/system/boot/loader/bootloaders.md
> @@ -0,0 +1,29 @@
> [...]
> +
> +- GRUB supports legacy BIOS and UEFI but not generic-extlinux-compatible configuration files
> +- systemd-boot supports only UEFI and relies on a working UEFI implementation for many things
> +- generic-extlinux-compatible is useful for systems like Raspberry Pi or similar
> +
> +## Installing multiple bootloaders at once {#sec-bootloaders-multiple}
> +
> +NixOS supports installing multiple bootloaders at once, most of the users are interested into installing one bootloader,

```suggestion
NixOS supports installing multiple bootloaders at once, but most users will only require one bootloader,
```
