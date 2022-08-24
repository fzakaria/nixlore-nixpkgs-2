From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia_x11_vulkan_beta: 470.62.13 -> 515.49.14
Date: Wed, 24 Aug 2022 19:17:28 +0000
Message-ID: <188191.rc954206994@nixpkgs.nixlore.dev>
In-Reply-To: <188191.rc954157218@nixpkgs.nixlore.dev>
References: <188191@nixpkgs.nixlore.dev> <188191.rc954157218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188191#discussion_r954206994
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -83,20 +83,11 @@ rec {
> [...]
> -        ++ (patch390 {
> +      (patch390 {
>            version = "5.18";
>            sha256 = "sha256-A6itoozgDWmXKQAU0D8bT2vUaZqh5G5Tg3d3E+CLOTs=";
> -        })
> -      ;
> +      });
>    };

Done, I'll pick 2bb6c5b24e0eb6ff3e778204de380d98e8395909 in a future PR.
