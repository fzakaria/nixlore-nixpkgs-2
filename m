From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gtk3: Use tracker3 for search
Date: Sat, 24 Oct 2020 12:23:45 +0000
Message-ID: <101537.rc511427496@nixpkgs.nixlore.dev>
In-Reply-To: <101537.patch.48234fdefa3d@nixpkgs.nixlore.dev>
References: <101537@nixpkgs.nixlore.dev> <101537.patch.48234fdefa3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101537#discussion_r511427496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -32,6 +32,8 @@
>  , sassc
>  , x11Support ? stdenv.isLinux
>  , waylandSupport ? stdenv.isLinux
> +, trackerSupport ? stdenv.isLinux
> +, tracker
>  , mesa
>  , wayland
>  , wayland-protocols

```suggestion
, mesa
, wayland
, wayland-protocols
, trackerSupport ? stdenv.isLinux
, tracker
```

Probably nicer to keep the wayland things together.
