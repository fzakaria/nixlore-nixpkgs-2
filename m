From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 20:04:29 +0000
Message-ID: <106574.rc692446722@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.bd38b059eae0@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.bd38b059eae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692446722
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix b/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix
> @@ -0,0 +1,15 @@
> +{
> +
> +  imports = [ ./amazon-image.nix ];
> +  # ec2.efi = true;

Is there a reason this is commented out? Should either have a comment to document why it's staying, but commented out, or be removed altogether.

(Having seen some of the later stuff, I imagine it's because it's not supported when used with ZFS?)
