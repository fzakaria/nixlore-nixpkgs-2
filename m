From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.8.3 -> 2.8.6 and fix build against Linux 6.3
Date: Sat, 27 May 2023 11:54:33 +0000
Message-ID: <234388.rc1207910530@nixpkgs.nixlore.dev>
In-Reply-To: <234388.patch.d915eb8adfee@nixpkgs.nixlore.dev>
References: <234388@nixpkgs.nixlore.dev> <234388.patch.d915eb8adfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234388#discussion_r1207910530
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
> @@ -1,16 +1,33 @@
> [...]
> +      (fetchpatch {
> +        url = "https://github.com/amzn/amzn-drivers/files/11504862/phc_kernel_6_2_fix.patch";
> +        hash = "sha256-/EBkISwXMd7t4WZjsG9KVP6vncFwcZq1QBsxQLXyWsY=";
> +      })
> +      # https://github.com/amzn/amzn-drivers/issues/270#issuecomment-1561924754
> +      (fetchpatch {
> +        url = "https://github.com/amzn/amzn-drivers/files/11559312/devlink_6_2_fix.patch";
> +        hash = "sha256-J7CnW3d2w3qFTH9jPBsOszOuBB2AWLyvKruLhO+YiWA=";

```suggestion
        hash = "sha256-Nc71u91G0dL+ld6ovqjHaE6X2TxduWeQYr5K0KdoA3Q=";
```
