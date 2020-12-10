From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 10 Dec 2020 21:53:49 +0000
Message-ID: <106574.rc540524150@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.71b3d1818197@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.71b3d1818197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r540524150
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -41,7 +56,7 @@ in {
>  
>      sizeMB = mkOption {
>        type = types.int;
> -      default = if config.ec2.hvm then 2048 else 8192;
> +      default = if config.ec2.hvm then 8192 else 8192;

```suggestion
      default = 8192;
```
