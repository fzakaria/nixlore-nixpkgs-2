From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 23:45:36 +0000
Message-ID: <207039.rc1171949020@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1171880509@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1171880509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171949020
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bootspec.nix b/nixos/tests/bootspec.nix
> @@ -108,9 +108,9 @@ in
>        machine.start()
>        machine.wait_for_unit("multi-user.target")
>  
> -      machine.succeed("test -e /run/current-system/bootspec/boot.json")

Addressed in https://github.com/NixOS/nixpkgs/pull/207039/commits/837efc6b31c62c4341df859f532a4df6188aa75f
