From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: add hyprlandSupport feature flag
Date: Thu, 03 Aug 2023 22:59:15 +0000
Message-ID: <247021.rc1283796835@nixpkgs.nixlore.dev>
In-Reply-To: <247021.patch.1ec4676be4bd@nixpkgs.nixlore.dev>
References: <247021@nixpkgs.nixlore.dev> <247021.patch.1ec4676be4bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247021#discussion_r1283796835
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -67,7 +73,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      meson ninja pkg-config scdoc wrapGAppsHook
> -  ] ++ lib.optional withMediaPlayer gobject-introspection;
> +  ] ++ lib.optional withMediaPlayer gobject-introspection
> +    ++ lib.optional hyprlandSupport gnused;

sed should be in stdenv already, you don't have to add it
