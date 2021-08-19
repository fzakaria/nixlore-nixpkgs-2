From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 22:15:34 +0000
Message-ID: <106574.rc692522351@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc692477055@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc692477055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692522351
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix b/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix
> @@ -0,0 +1,13 @@
> [...]
> +  ec2.zfs = {
> +    enable = true;
> +    datasets = {
> +      "tank/system/root".mount = "/";
> +      "tank/system/var".mount = "/var";
> +      "tank/local/nix".mount = "/nix";
> +      "tank/user/home".mount = "/home";
> +      "boot/boot".mount = "/boot";

I don't know. I don't know the expectations with regards to the amazon images generation. I don't know what someone *wanting* to use ZFS would expect to see from a prebuilt image using ZFS.
