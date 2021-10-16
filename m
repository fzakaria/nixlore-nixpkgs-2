From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 16:54:48 +0000
Message-ID: <141883.rc730286736@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.5b94a60ae7d8@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.5b94a60ae7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730286736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
> @@ -0,0 +1,225 @@
> [...]
> +
> +  plasma5 = let
> +    mkPlasma5 = import ../desktops/plasma-5;
> +    attrs = {
> +      inherit libsForQt6;
> +      inherit (pkgs) config lib fetchurl;
> +      gconf = pkgs.gnome2.GConf;
> +      inherit (pkgs) gsettings-desktop-schemas;

```suggestion
      inherit (pkgs) config lib fetchurl gsettings-desktop-schemas;
      gconf = pkgs.gnome2.GConf;
```
