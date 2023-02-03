From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin(go-packages): init at 20.8
Date: Fri, 03 Feb 2023 08:30:29 +0000
Message-ID: <213522.rc1095479634@nixpkgs.nixlore.dev>
In-Reply-To: <213522.rc1094630959@nixpkgs.nixlore.dev>
References: <213522@nixpkgs.nixlore.dev> <213522.rc1094630959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213522#discussion_r1095479634
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/go-lib/default.nix b/pkgs/desktops/deepin/go-package/go-lib/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, gdk-pixbuf
> +, pulseaudio
> +, mobile-broadband-provider-info
> +, runtimeShell
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "go-lib";

In fact, go-lib does not support go modules, this project has the following files：
backlight/keyboard/testdata/input7::capslock/
backlight/keyboard/testdata/xxx::kbd_backlight/

“::” in file name is illegal for go
