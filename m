From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {deepin/dde}-kwin: init
Date: Sat, 11 Feb 2023 12:20:58 +0000
Message-ID: <215075.rc1103618244@nixpkgs.nixlore.dev>
In-Reply-To: <215075.patch.a89f0a0e0734@nixpkgs.nixlore.dev>
References: <215075@nixpkgs.nixlore.dev> <215075.patch.a89f0a0e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215075#discussion_r1103618244
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/deepin-kwin/default.nix b/pkgs/desktops/deepin/core/deepin-kwin/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +    xorg.libXcursor
> +    xorg.xcbutilcursor
> +    xorg.libXtst
> +  ];
> +
> +  cmakeFlags = [
> +    "-DKWIN_BUILD_RUNNERS=OFF"
> +    "-DDEFINE_DDE_DOCK_PATH=/run/current-system/sw/bin"

What's this for?
