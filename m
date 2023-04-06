From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deepin(core part2): init at 20.8
Date: Thu, 06 Apr 2023 02:20:14 +0000
Message-ID: <224016.rc1159219704@nixpkgs.nixlore.dev>
In-Reply-To: <224016.rc1159109545@nixpkgs.nixlore.dev>
References: <224016@nixpkgs.nixlore.dev> <224016.rc1159109545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224016#discussion_r1159219704
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-clipboard/default.nix b/pkgs/desktops/deepin/core/dde-clipboard/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    gio-qt
> +    kwayland
> +    glibmm
> +    gtest
> +  ];
> +
> +  cmakeFlags = [
> +    "-DUSE_DEEPIN_WAYLAND=OFF"

This depends on very old `kwayland`，can't compile now
