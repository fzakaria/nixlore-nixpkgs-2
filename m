From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_5_19: drop
Date: Wed, 02 Nov 2022 12:48:21 +0000
Message-ID: <198992.rc1011708961@nixpkgs.nixlore.dev>
In-Reply-To: <198992.rc1010803773@nixpkgs.nixlore.dev>
References: <198992@nixpkgs.nixlore.dev> <198992.rc1010803773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198992#discussion_r1011708961
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -193,7 +188,7 @@ in {
>         else testing;
>  
>      linux_testing_bcachefs = callPackage ../os-specific/linux/kernel/linux-testing-bcachefs.nix rec {
> -      kernel = linux_5_19;
> +      kernel = linux_6_0;

Fixed by updating the patches
