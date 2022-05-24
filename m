From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3backer: init
Date: Tue, 24 May 2022 17:51:45 +0000
Message-ID: <169835.rc880798138@nixpkgs.nixlore.dev>
In-Reply-To: <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
References: <169835@nixpkgs.nixlore.dev> <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169835#discussion_r880798138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/s3backer.nix b/nixos/modules/services/network-filesystems/s3backer.nix
> @@ -0,0 +1,97 @@
> [...]
> +      default = "/var/lib/s3backer/${name}";
> +      type = types.str;
> +      description = "Mount point for s3backer FUSE filesystem";
> +    };
> +    size = mkOption {
> +      type = types.str;
> +      description = ''
> +        Specify the size (in bytes) of the backed file to be exported by the filesystem.  The size may have an optional suffix 'K' for kilobytes, 'M'for megabytes, 'G' for gigabytes, 'T' for terabytes, 'E' for exabytes, 'Z' for zettabytes, or 'Y' for yottabytes.

```suggestion
        Specify the size (in bytes) of the backed file to be exported by the filesystem. 
        The size may have an optional suffix 'K' for Kilobytes, 'M' for Megabytes, 'G' for Gigabytes, 'T' for Terabytes, 'E' for Exabytes, 'Z' for Zettabytes, or 'Y' for Yottabytes.
```
