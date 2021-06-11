From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sd-image-riscv64-qemu: init
Date: Fri, 11 Jun 2021 12:10:17 +0000
Message-ID: <125451.rc649926359@nixpkgs.nixlore.dev>
In-Reply-To: <125451.patch.16a907b00bc0@nixpkgs.nixlore.dev>
References: <125451@nixpkgs.nixlore.dev> <125451.patch.16a907b00bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125451#discussion_r649926359
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -96,6 +97,12 @@ addEntry() {
>      fi
>      echo "  LINUX ../nixos/$(basename $kernel)"
>      echo "  INITRD ../nixos/$(basename $initrd)"
> +    echo "  APPEND init=$path/init $extraParams"

Change seems fine. Do we have a test for extlinux-conf-builder?
