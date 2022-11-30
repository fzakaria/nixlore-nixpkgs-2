From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc: apply recommendations from distrobuilder
Date: Wed, 30 Nov 2022 15:10:21 +0000
Message-ID: <203609.rc1036093310@nixpkgs.nixlore.dev>
In-Reply-To: <203609.rc1034886705@nixpkgs.nixlore.dev>
References: <203609@nixpkgs.nixlore.dev> <203609.rc1034886705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203609#discussion_r1036093310
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -146,12 +146,31 @@ in
> [...]
> +          # Additional settings for privileged containers
> +          ProtectHome=no
> +          ProtectSystem=no
> +          PrivateDevices=no
> +          PrivateTmp=no
> +          ProtectKernelLogs=no
> +          ProtectKernelModules=no
> +          ReadWritePaths=

Sounds great :+1:
