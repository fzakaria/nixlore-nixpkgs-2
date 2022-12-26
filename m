From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Mon, 26 Dec 2022 11:10:15 +0000
Message-ID: <207039.rc1057195365@nixpkgs.nixlore.dev>
In-Reply-To: <207039@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1057195365
X-GitHub-Login: RaitoBezarius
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

need to say why this is needed but basically: our closure size increased and unsure this is working on master at all
