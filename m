From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin(go-packages): init at 20.8
Date: Thu, 09 Feb 2023 10:19:32 +0000
Message-ID: <213522.rc1101247908@nixpkgs.nixlore.dev>
In-Reply-To: <213522.rc1094630959@nixpkgs.nixlore.dev>
References: <213522@nixpkgs.nixlore.dev> <213522.rc1094630959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213522#discussion_r1101247908
X-GitHub-Login: SuperSandro2000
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

As long as we don't need to patch to much around it. Otherwise we could just create a go.mod and use that.
