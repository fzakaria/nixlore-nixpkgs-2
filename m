From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.9_=E2=86=92_2.1.10?=
Date: Sun, 16 Apr 2023 11:50:03 +0000
Message-ID: <226230.rc1167877383@nixpkgs.nixlore.dev>
In-Reply-To: <226230.rc1167859944@nixpkgs.nixlore.dev>
References: <226230@nixpkgs.nixlore.dev> <226230.rc1167859944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226230#discussion_r1167877383
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -227,42 +227,25 @@ in {
> [...]
> +    sha256 = "sha256-ZREe6r7Z8JPj6dEmJesU1hVFwegx0J5CYeZ2b4draKY=";
>    };
> 
>    zfsUnstable = common {
>      # check the release notes for compatible kernels
> -    # NOTE:
> -    #   zfs-2.1.9<=x<=2.1.10 is broken with aarch64-linux-6.2
> -    #   for future releases, please delete this condition.

```
ERROR: modpost: GPL-incompatible module zcommon.ko uses GPL-only symbol 'kernel_neon_begin'
ERROR: modpost: GPL-incompatible module zcommon.ko uses GPL-only symbol 'kernel_neon_end'
ERROR: modpost: GPL-incompatible module zfs.ko uses GPL-only symbol 'kernel_neon_end'
ERROR: modpost: GPL-incompatible module zfs.ko uses GPL-only symbol 'kernel_neon_begin'
```
