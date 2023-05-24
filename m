From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: fix qemu build failure
Date: Wed, 24 May 2023 21:28:55 +0000
Message-ID: <233517.rc1204776898@nixpkgs.nixlore.dev>
In-Reply-To: <233517.patch.6a20c1325880@nixpkgs.nixlore.dev>
References: <233517@nixpkgs.nixlore.dev> <233517.patch.6a20c1325880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233517#discussion_r1204776898
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -219,7 +219,7 @@ with lib;
>              '')
>            ];
>  
> -          buildInputs = super.buildInputs ++ [ pkgs.libuuid ];
> +          buildInputs = super.buildInputs ++ [ pkgs.libuuid pkgs.perl ];

not nativeBuildInputs?
