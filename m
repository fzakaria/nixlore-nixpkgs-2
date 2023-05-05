From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: offer Linux kernel DRM circumvention option to enable ZFS on 6.2+
Date: Fri, 05 May 2023 09:56:52 +0000
Message-ID: <227165.rc1185908990@nixpkgs.nixlore.dev>
In-Reply-To: <227165.patch.6d94dfc26020@nixpkgs.nixlore.dev>
References: <227165@nixpkgs.nixlore.dev> <227165.patch.6d94dfc26020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227165#discussion_r1185908990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -312,6 +312,24 @@ in
> [...]
>          '';
>        };
> +
> +      removeLinuxDRM = lib.mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mkDoc ''
> +          Linux 6.2 dropped some kernel symbols required on aarch64 required by zfs.

```suggestion
          Linux 6.2 dropped some kernel symbols required on aarch64 by zfs.
```
