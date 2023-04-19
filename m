From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 21:39:38 +0000
Message-ID: <207039.rc1171880509@nixpkgs.nixlore.dev>
In-Reply-To: <207039.patch.e3a41f3fec8d@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.patch.e3a41f3fec8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171880509
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bootspec.nix b/nixos/tests/bootspec.nix
> @@ -108,9 +108,9 @@ in
>        machine.start()
>        machine.wait_for_unit("multi-user.target")
>  
> -      machine.succeed("test -e /run/current-system/bootspec/boot.json")

Shouldn't these changes/fixes be addressed elsewhere? It seems like it does not really belong here.
