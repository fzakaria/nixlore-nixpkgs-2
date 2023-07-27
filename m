From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: drop as EOL
Date: Thu, 27 Jul 2023 16:07:47 +0000
Message-ID: <244883.rc1276510564@nixpkgs.nixlore.dev>
In-Reply-To: <244883.rc1271339307@nixpkgs.nixlore.dev>
References: <244883@nixpkgs.nixlore.dev> <244883.rc1271339307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244883#discussion_r1276510564
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -11,17 +11,11 @@ let
> [...]
>    kernelCompatible = if stdenv'.isx86_64 || removeLinuxDRM
>      then kernel.kernelOlder "6.4"
>      else kernel.kernelOlder "6.2";
> 
> -  latestCompatibleLinuxPackages = if stdenv'.isx86_64 || removeLinuxDRM then
> -    linuxKernel.packages.linux_6_3
> -  else
> -    linuxKernel.packages.linux_6_1;

Let's proceed now.
