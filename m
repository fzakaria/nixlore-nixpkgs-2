From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: init at 3.11.33-jupiter-3.3-2
Date: Fri, 22 Jul 2022 14:25:35 +0000
Message-ID: <181788.rc927706386@nixpkgs.nixlore.dev>
In-Reply-To: <181788.patch.a3f954f99146@nixpkgs.nixlore.dev>
References: <181788@nixpkgs.nixlore.dev> <181788.patch.a3f954f99146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181788#discussion_r927706386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      cmake
> +      meson
> +      pkg-config
> +      ninja
> +      makeBinaryWrapper
> +    ];

```suggestion
    nativeBuildInputs = [
      cmake
      meson
      pkg-config
      ninja
      makeBinaryWrapper
    ];

    buildInputs = [
      xorg.libXdamage
      xorg.libXcomposite
      xorg.libXrender
      xorg.libXext
      xorg.libXxf86vm
      xorg.libXtst
      xorg.libXres
      xorg.libXi
      libdrm
      libliftoff
      vulkan-loader
      glslang
      SDL2
      wayland
      wayland-protocols
      wlroots
      xwayland
      libseat
      libinput
      libxkbcommon
      udev
      pixman
      pipewire
      libcap
      stb
    ];
```
