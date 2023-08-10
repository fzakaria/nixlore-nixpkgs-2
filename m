From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.keymash: init at 0.1.1
Date: Thu, 10 Aug 2023 14:15:22 +0000
Message-ID: <248249.rc1290204381@nixpkgs.nixlore.dev>
In-Reply-To: <248249.patch.974ed0fb5cc2@nixpkgs.nixlore.dev>
References: <248249@nixpkgs.nixlore.dev> <248249.patch.974ed0fb5cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248249#discussion_r1290204381
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/keymash/default.nix b/pkgs/os-specific/linux/keymash/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "INSTALL_MOD_PATH=$(out)"
> +  ];
> +
> +  meta = with lib; {
> +    longDescription = ''
> +      The gay keymash device driver!
> +      /dev/keymash provides an endless supply of lowercase characters from the QWERTY home row in a cryptographically secure random order.

This is not true as stated in the project's README.

Furthermore:
> The license already disclaims any warranty, but i would like to make it crystal clear that i literally have no idea how to use a computer. Assume this module will completely brick your system.
