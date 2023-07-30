From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: stable supports up to Linux 6.4
Date: Sun, 30 Jul 2023 08:19:24 +0000
Message-ID: <245561.rc1278529394@nixpkgs.nixlore.dev>
In-Reply-To: <245561.patch.0899575b3dac@nixpkgs.nixlore.dev>
References: <245561@nixpkgs.nixlore.dev> <245561.patch.0899575b3dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245561#discussion_r1278529394
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -13,10 +13,10 @@ callPackage ./generic.nix args {
>    # check the release notes for compatible kernels
>    kernelCompatible =
>      if stdenv'.isx86_64 || removeLinuxDRM
> -    then kernel.kernelOlder "6.4"

Please also update unstable.
