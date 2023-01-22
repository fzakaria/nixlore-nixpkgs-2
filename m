From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd-boot: fix tests and upgrade issues
Date: Sun, 22 Jan 2023 16:56:03 +0000
Message-ID: <211723.rc1083499243@nixpkgs.nixlore.dev>
In-Reply-To: <211723.patch.8736edfd9547@nixpkgs.nixlore.dev>
References: <211723@nixpkgs.nixlore.dev> <211723.patch.8736edfd9547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211723#discussion_r1083499243
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -211,7 +211,7 @@ let
>              ''
>                mkdir $out
>                diskImage=$out/disk.img
> -              ${qemu}/bin/qemu-img create -f qcow2 $diskImage "60M"
> +              ${qemu}/bin/qemu-img create -f qcow2 $diskImage "120M"

Do we really need to double the size of the ESP partition?
