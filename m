From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Mon, 01 May 2023 09:29:59 +0000
Message-ID: <228018.rc1181482817@nixpkgs.nixlore.dev>
In-Reply-To: <228018.rc1181024421@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev> <228018.rc1181024421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#discussion_r1181482817
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -28,7 +28,10 @@ rec {
>  
>        baseConfig = "powernv_defconfig";
>        target = "vmlinux";

https://github.com/NixOS/nixpkgs/blob/78f5472f4a792679879ac6a8cc0806dd1d9cac59/pkgs/os-specific/linux/kernel/manual-config.nix#L299-L305
