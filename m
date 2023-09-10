From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Linux kernel updates 2023-09-06
Date: Sun, 10 Sep 2023 16:07:32 +0000
Message-ID: <253991.rc1320794670@nixpkgs.nixlore.dev>
In-Reply-To: <253991.patch.a3c4740523b5@nixpkgs.nixlore.dev>
References: <253991@nixpkgs.nixlore.dev> <253991.patch.a3c4740523b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253991#discussion_r1320794670
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-6.5.nix b/pkgs/os-specific/linux/kernel/linux-6.5.nix
> @@ -3,7 +3,7 @@
>  with lib;
>  
>  buildLinux (args // rec {
> -  version = "6.5.1";

You changed the `version`, but not the `hash`.
This broke `kernel_latest`, and  is already on nixos-unstable-small
