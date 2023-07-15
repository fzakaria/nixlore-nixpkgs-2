From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 14:37:56 +0000
Message-ID: <243569.rc1264444276@nixpkgs.nixlore.dev>
In-Reply-To: <243569.patch.8811500a671c@nixpkgs.nixlore.dev>
References: <243569@nixpkgs.nixlore.dev> <243569.patch.8811500a671c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243569#discussion_r1264444276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trelay/default.nix b/pkgs/os-specific/linux/trelay/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "INSTALL_MOD_PATH=$(out)"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A kernel module that relays ethernet packets between two devices";
> +    longDescription = ''
> +      A kernel module that relays ethernet packets between two devices (similar to a bridge),

description and longDescription should not be duplicated
