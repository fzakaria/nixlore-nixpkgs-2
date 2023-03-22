From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator: fix aarch64 build
Date: Wed, 22 Mar 2023 00:47:21 +0000
Message-ID: <222432.rc1144120551@nixpkgs.nixlore.dev>
In-Reply-To: <222432.patch.817030a8ca60@nixpkgs.nixlore.dev>
References: <222432@nixpkgs.nixlore.dev> <222432.patch.817030a8ca60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222432#discussion_r1144120551
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2814,13 +2814,13 @@ with pkgs;
> [...]
>      # https://github.com/NixOS/nixpkgs/issues/216770
>      gtk4 = pkgs.gtk4.overrideAttrs (_: rec {
> -      version = "4.9.4";
> +      version = "4.10.0";
>        src = fetchurl {
>          url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor version}/gtk-${version}.tar.xz";
> -        sha256 = "sha256-kaOv1YQB1OXYHjCwjuPxE6R2j/EBQDNqcqMmx3JyvjA=";
> +        sha256 = "sha256-jcHnw7OkZ3Lw+kFqjKP9IdDQs7A/swfS5zJ+vuaWJuQ=";

```suggestion
        hash = "sha256-jcHnw7OkZ3Lw+kFqjKP9IdDQs7A/swfS5zJ+vuaWJuQ=";
```
