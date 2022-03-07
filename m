From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `linux_zen` & `linux_lqx`: unify, add `updateScript` & `linux_lqx` -> 5.18.7
Date: Mon, 07 Mar 2022 08:52:18 +0000
Message-ID: <161773.rc820491453@nixpkgs.nixlore.dev>
In-Reply-To: <161773.rc820121871@nixpkgs.nixlore.dev>
References: <161773@nixpkgs.nixlore.dev> <161773.rc820121871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161773#discussion_r820491453
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -0,0 +1,40 @@
> +{ lib, fetchFromGitHub, buildLinux, ... } @ args:

I mean the kernelPatches that are applied to all of our kernels. There might be new ones for newer kernel versions or old ones get obviated. Since zen and lqx have different release cadences, the patches might need to be different aswell.
