From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.keymash: init at 0.1.1
Date: Fri, 11 Aug 2023 23:23:32 +0000
Message-ID: <248249.rc1291860154@nixpkgs.nixlore.dev>
In-Reply-To: <248249.rc1290204381@nixpkgs.nixlore.dev>
References: <248249@nixpkgs.nixlore.dev> <248249.rc1290204381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248249#discussion_r1291860154
X-GitHub-Login: Janik-Haag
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

> /dev/keymash ... It provides an endless supply of lowercase characters from the QWERTY home row in a cryptographically secure random order¹.

is stated in the README
