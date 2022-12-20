From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 20 Dec 2022 08:50:43 +0000
Message-ID: <203641.rc1053054077@nixpkgs.nixlore.dev>
In-Reply-To: <203641.patch.de58e3388c0c@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.patch.de58e3388c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1053054077
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -43,7 +43,7 @@ in {
>  
>      sizeMB = mkOption {
>        type = with types; either (enum [ "auto" ]) int;
> -      default = 2048;
> +      default = 2252;

The commit does not say why the disk size was bumped.
