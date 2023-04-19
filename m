From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 23:11:05 +0000
Message-ID: <207039.rc1171932926@nixpkgs.nixlore.dev>
In-Reply-To: <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171932926
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1087,8 +1055,8 @@ in
>            neededForBoot = true;
>          };
>          # see note [Disk layout with `useBootLoader`]

This note doesn't exist anymore.
