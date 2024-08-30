From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Fri, 30 Aug 2024 18:27:14 +0000
Message-ID: <233707.rc1739233185@nixpkgs.nixlore.dev>
In-Reply-To: <233707.patch.c653608dcd31@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev> <233707.patch.c653608dcd31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#discussion_r1739233185
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/filesystems-overlayfs.nix b/nixos/tests/filesystems-overlayfs.nix
> @@ -26,7 +26,6 @@ in
>  
>    nodes.machine = { config, pkgs, ... }: {
>      boot.initrd.systemd.enable = true;
> -    boot.initrd.availableKernelModules = [ "overlay" ];

Help me understand why this needed to leave? Is it just excess to requirements now?
