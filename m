From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Sun, 25 Sep 2022 14:18:43 +0000
Message-ID: <191357.rc979413361@nixpkgs.nixlore.dev>
In-Reply-To: <191357.patch.13961bf28e4e@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev> <191357.patch.13961bf28e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#discussion_r979413361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kpipewire.nix b/pkgs/desktops/plasma-5/kpipewire.nix
> @@ -0,0 +1,15 @@
> +{
> +  mkDerivation,
> +  extra-cmake-modules,
> +  kwayland, ki18n, kcoreaddons, plasma-wayland-protocols,
> +  libepoxy, ffmpeg, mesa, pipewire, wayland
> +}:

```suggestion
{
, mkDerivation,
, extra-cmake-modules
, kwayland
, ki18n
, kcoreaddons
, plasma-wayland-protocols,
, libepoxy
, ffmpeg
, mesa
, pipewire
, wayland
}:
```
same as above and reflowing this makes the diffs always unnecessarily hard to understand.
