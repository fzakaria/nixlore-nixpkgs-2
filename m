From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {deepin/dde}-kwin: init
Date: Tue, 11 Apr 2023 06:32:22 +0000
Message-ID: <215075.rc1162357260@nixpkgs.nixlore.dev>
In-Reply-To: <215075.rc1161894156@nixpkgs.nixlore.dev>
References: <215075@nixpkgs.nixlore.dev> <215075.rc1161894156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215075#discussion_r1162357260
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/deepin-kwin/default.nix b/pkgs/desktops/deepin/core/deepin-kwin/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +    kpackage
> +    plasma-framework
> +    kcmutils
> +    knewstuff
> +    kdecoration
> +    kscreenlocker
> +
> +    valgrind

We don't need valgrind, this should be a mistake, I will recheck the dependencies
