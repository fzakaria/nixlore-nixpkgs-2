From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `linux_zen` & `linux_lqx`: unify, add `updateScript` & `linux_lqx` -> 5.18.7
Date: Sat, 05 Mar 2022 16:37:17 +0000
Message-ID: <161773.rc820123894@nixpkgs.nixlore.dev>
In-Reply-To: <161773.rc820121871@nixpkgs.nixlore.dev>
References: <161773@nixpkgs.nixlore.dev> <161773.rc820121871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161773#discussion_r820123894
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -0,0 +1,40 @@
> +{ lib, fetchFromGitHub, buildLinux, ... } @ args:

It seems all works
```
nix-repl> linuxKernel.kernels.zenKernels.zen.kernelPatches
[ { ... } { ... } ]
nix-repl> linuxKernel.kernels.zenKernels.lqx.kernelPatches
[ { ... } { ... } ]
```
And args are same for both zen and lqx
