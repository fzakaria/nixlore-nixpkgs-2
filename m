From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: add additionalSpace, bootSize and diskSize options
Date: Wed, 21 Jun 2023 13:32:16 +0000
Message-ID: <238735.rc1237010579@nixpkgs.nixlore.dev>
In-Reply-To: <238735.rc1236856129@nixpkgs.nixlore.dev>
References: <238735@nixpkgs.nixlore.dev> <238735.rc1236856129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238735#discussion_r1237010579
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -234,6 +253,8 @@ with lib;
>          mkdir -p $out/nix-support
>          echo "file vma $out/vzdump-qemu-${cfg.filenameSuffix}.vma.zst" >> $out/nix-support/hydra-build-products
>        '';
> +      bootSize = cfg.qemuConf.bootSize;
> +      diskSize = cfg.qemuConf.diskSize;

> Yep, that would be useful to have too.

* added it as well
* forced pushed the changes with better fitting commit message
* changed name of PR
* tested the `additionalSpace` option -> worked just fine
