From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renoise: Add desktop item
Date: Tue, 09 Mar 2021 20:36:42 +0000
Message-ID: <115606.rc590700981@nixpkgs.nixlore.dev>
In-Reply-To: <115606.rc590679445@nixpkgs.nixlore.dev>
References: <115606@nixpkgs.nixlore.dev> <115606.rc590679445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115606#discussion_r590700981
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -47,6 +47,18 @@ stdenv.mkDerivation rec {
> [...]
> +    // Desktop item
> +    mkdir -p $out/share/applications
> +    cp -r Installer/renoise.desktop $out/share/applications/renoise.desktop
> +
> +    // Desktop item icons
> +    mkdir -p $out/share/icons/hicolor/48x48/apps
> +    mkdir -p $out/share/icons/hicolor/64x64/apps
> +    mkdir -p $out/share/icons/hicolor/128x128/apps

ah good idea, thanks
