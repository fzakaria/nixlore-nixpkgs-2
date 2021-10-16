From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Sat, 16 Oct 2021 18:19:32 +0000
Message-ID: <139657.rc730295893@nixpkgs.nixlore.dev>
In-Reply-To: <139657.patch.0a6c143cd73e@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev> <139657.patch.0a6c143cd73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#discussion_r730295893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwayland-integration.nix b/pkgs/desktops/plasma-5/kwayland-integration.nix
> @@ -2,10 +2,11 @@
> [...]
> +  wayland-protocols, wayland-scanner, wayland
>  }:
>  
>  mkDerivation {
>    name = "kwayland-integration";
>    nativeBuildInputs = [ extra-cmake-modules ];
> -  buildInputs = [ kguiaddons kidletime kwindowsystem kwayland qtbase ];
> +  buildInputs = [ kguiaddons kidletime kwindowsystem kwayland qtbase wayland-protocols wayland-scanner wayland ];

wayland-scanner belongs into nativeBuildInputs.
