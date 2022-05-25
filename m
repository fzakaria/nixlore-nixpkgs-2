From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: Fix library path in libraries, fix ZFS mount options
Date: Wed, 25 May 2022 21:25:32 +0000
Message-ID: <172707.rc882128406@nixpkgs.nixlore.dev>
In-Reply-To: <172707.patch.9eb704b65a43@nixpkgs.nixlore.dev>
References: <172707@nixpkgs.nixlore.dev> <172707.patch.9eb704b65a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172707#discussion_r882128406
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -107,6 +110,22 @@ let
>          copy_bin_and_libs $BIN
>        done
>  
> +
> +      # Filesystems using the "zfsutil" option do mount regardless of the
> +      # mount.zfs(8) helper, but it is required to ensure that ZFS properies are

"properties"
