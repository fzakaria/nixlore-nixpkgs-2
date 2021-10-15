From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma5: 5.22.5 -> 5.23.0
Date: Fri, 15 Oct 2021 12:44:54 +0000
Message-ID: <141670.rc729784194@nixpkgs.nixlore.dev>
In-Reply-To: <141670.patch.009738fd276c@nixpkgs.nixlore.dev>
References: <141670@nixpkgs.nixlore.dev> <141670.patch.009738fd276c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141670#discussion_r729784194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/libkscreen/default.nix b/pkgs/desktops/plasma-5/libkscreen/default.nix
> @@ -1,13 +1,17 @@
> [...]
>  
>  mkDerivation {
>    name = "libkscreen";
>    nativeBuildInputs = [ extra-cmake-modules ];
> -  buildInputs = [ kwayland libXrandr qtx11extras ];
> +  buildInputs = [
> +    kwayland libXrandr qtx11extras
> +    plasma-wayland-protocols wayland-scanner wayland

```suggestion
    plasma-wayland-protocols wayland
```
wayland-scanner goes to native.
