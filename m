From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Wed, 04 Jan 2023 15:34:45 +0000
Message-ID: <208614.rc1061609373@nixpkgs.nixlore.dev>
In-Reply-To: <208614.rc1061603206@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev> <208614.rc1061603206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#discussion_r1061609373
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -291,7 +291,7 @@ let
>            # builds stuff in the VM, needs more juice
>            virtualisation.diskSize = 8 * 1024;
>            virtualisation.cores = 8;
> -          virtualisation.memorySize = 1536;
> +          virtualisation.memorySize = 2047;

https://github.com/NixOS/nixpkgs/commit/aa3b13549fbd4d5da27bdf07b6cb66555e837b8e
https://hydra.nixos.org/build/24983009
on i686-linux

`machine# qemu: at most 2047 MB RAM can be simulated`
