From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] StarUML: 2.8.1 -> 4.0.1
Date: Tue, 24 Aug 2021 21:54:19 +0000
Message-ID: <135599.rc695243635@nixpkgs.nixlore.dev>
In-Reply-To: <135599.patch.e7ba48d87d03@nixpkgs.nixlore.dev>
References: <135599@nixpkgs.nixlore.dev> <135599.patch.e7ba48d87d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135599#discussion_r695243635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
> @@ -1,23 +1,32 @@
> [...]
> +  xorg.libX11 xorg.libxcb xorg.libXcomposite
> +  xorg.libXcursor xorg.libXext xorg.libXfixes
> +  xorg.libXi xorg.libXrender xorg.libXtst
> +  nss nspr atk at-spi2-atk dbus
> +  gdk-pixbuf pango cairo
> +  xorg.libXrandr expat libdrm
> +  mesa alsa-lib at-spi2-core
> +  cups ];

```suggestion
  cups
  ];
```
