From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `linux_zen` & `linux_lqx`: unify, add `updateScript` & `linux_lqx` -> 5.18.7
Date: Sat, 05 Mar 2022 18:28:43 +0000
Message-ID: <161773.rc820134708@nixpkgs.nixlore.dev>
In-Reply-To: <161773.rc820121871@nixpkgs.nixlore.dev>
References: <161773@nixpkgs.nixlore.dev> <161773.rc820121871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161773#discussion_r820134708
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -0,0 +1,40 @@
> +{ lib, fetchFromGitHub, buildLinux, ... } @ args:

Problem is that the args might need to be different in the future. zen might be a version ahead and not need a patch anymore for example.
