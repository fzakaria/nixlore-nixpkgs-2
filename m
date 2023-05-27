From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.8.3 -> 2.8.6 and fix build against Linux 6.3
Date: Sat, 27 May 2023 11:54:52 +0000
Message-ID: <234388.rc1207910751@nixpkgs.nixlore.dev>
In-Reply-To: <234388.patch.d915eb8adfee@nixpkgs.nixlore.dev>
References: <234388@nixpkgs.nixlore.dev> <234388.patch.d915eb8adfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234388#discussion_r1207910751
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
> @@ -1,16 +1,33 @@
> [...]
> +      # https://github.com/amzn/amzn-drivers/issues/270#issuecomment-1561924754
> +      (fetchpatch {
> +        url = "https://github.com/amzn/amzn-drivers/files/11559312/devlink_6_2_fix.patch";
> +        hash = "sha256-J7CnW3d2w3qFTH9jPBsOszOuBB2AWLyvKruLhO+YiWA=";
> +      })
> +      (fetchpatch {
> +        url = "https://github.com/amzn/amzn-drivers/files/11559314/devlink_6_3_fix.patch";
> +        hash = "sha256-1ArmJyotZQm+9fLdiQcT+3oCmjzUfJn2saWVU0vA/pg=";

```suggestion
        hash = "sha256-aEQTbwHC1DcDrtj188eoGzi3GU9MXnwIxuJW4L7qb/I=";
```
