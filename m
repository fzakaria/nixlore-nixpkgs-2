From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Mon, 05 Dec 2022 01:46:42 +0000
Message-ID: <203641.rc1039079100@nixpkgs.nixlore.dev>
In-Reply-To: <203641.rc1039067884@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.rc1039067884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1039079100
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -70,6 +82,13 @@
>  , # Disk image format, one of qcow2, qcow2-compressed, vdi, vpc, raw.
>    format ? "raw"
>  
> +  # Whether to fix partitions GUIDs/UUIDs to arbitrary values.

You are totally right!
