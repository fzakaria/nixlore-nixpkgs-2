From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 20 Dec 2022 21:18:14 +0000
Message-ID: <203641.rc1053760876@nixpkgs.nixlore.dev>
In-Reply-To: <203641.rc1053052924@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.rc1053052924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1053760876
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -17,7 +17,7 @@
>    # either "efi" or "hybrid"
>    # This will be undersized slightly, as this is actually the offset of
>    # the end of the partition. Generally it will be 1MiB smaller.
> -  bootSize ? "256MiB"
> +  bootSize ? "256M"

Right
