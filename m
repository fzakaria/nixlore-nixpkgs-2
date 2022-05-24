From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-progs: add udevSupport arg
Date: Tue, 24 May 2022 22:20:14 +0000
Message-ID: <174323.rc881003584@nixpkgs.nixlore.dev>
In-Reply-To: <174323.patch.89fb11befe4c@nixpkgs.nixlore.dev>
References: <174323@nixpkgs.nixlore.dev> <174323.patch.89fb11befe4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174323#discussion_r881003584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
> @@ -4,6 +4,8 @@
>  , acl, attr, e2fsprogs, libuuid, lzo, udev, zlib
>  , runCommand, btrfs-progs
>  , gitUpdater
> +
> +, disableUdev ? false

```suggestion
, udevSupport ? true
```
