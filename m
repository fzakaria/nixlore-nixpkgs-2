From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfig: Install icons and fix desktop file
Date: Wed, 23 Mar 2022 02:38:47 +0000
Message-ID: <165317.rc832794060@nixpkgs.nixlore.dev>
In-Reply-To: <165317.patch.974ede575bbe@nixpkgs.nixlore.dev>
References: <165317@nixpkgs.nixlore.dev> <165317.patch.974ede575bbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165317#discussion_r832794060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xfig/default.nix b/pkgs/applications/graphics/xfig/default.nix
> @@ -43,6 +45,19 @@ stdenv.mkDerivation rec {
>  
>      wrapProgram $out/bin/xfig \
>        --set XAPPLRESDIR $out/share/X11/app-defaults
> +
> +    mkdir -p $out/share/icons/hicolor/16x16/apps
> +    mkdir -p $out/share/icons/hicolor/22x22/apps
> +    mkdir -p $out/share/icons/hicolor/48x48/apps
> +    mkdir -p $out/share/icons/hicolor/64x64/apps

```suggestion
    mkdir -p $out/share/icons/hicolor/{16x16,22x22,48x48,64x64}/apps

```
