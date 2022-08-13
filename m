From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: init at 0.8.6
Date: Sat, 13 Aug 2022 22:46:32 +0000
Message-ID: <185596.rc945205369@nixpkgs.nixlore.dev>
In-Reply-To: <185596.patch.026e049f69a3@nixpkgs.nixlore.dev>
References: <185596@nixpkgs.nixlore.dev> <185596.patch.026e049f69a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185596#discussion_r945205369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    xorg.libXxf86vm
> +    xorg.libXinerama
> +    gtk3
> +    libayatana-appindicator-gtk3
> +  ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];

```suggestion
  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    xorg.libX11
    xorg.libXcursor
    xorg.libXrandr
    xorg.libXxf86vm
    xorg.libXinerama
    gtk3
    libayatana-appindicator-gtk3
  ];
```
