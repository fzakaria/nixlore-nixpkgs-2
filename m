From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] zen-kernels: update
Date: Wed, 28 Jul 2021 13:58:05 +0000
Message-ID: <131805.rc678327659@nixpkgs.nixlore.dev>
In-Reply-To: <131805.rc678258063@nixpkgs.nixlore.dev>
References: <131805@nixpkgs.nixlore.dev> <131805.rc678258063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131805#discussion_r678327659
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-lqx.nix b/pkgs/os-specific/linux/kernel/linux-lqx.nix
> @@ -1,7 +1,7 @@
>  { lib, fetchFromGitHub, buildLinux, linux_zen, ... } @ args:
>  
>  let
> -  version = "5.12.14";
> +  version = "5.12.19";
>    suffix = "lqx2";

Derp, I didn't notice this was going into `21.05` 🤦.
