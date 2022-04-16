From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unigine-valley: add desktop icon and change libGL to libglvnd
Date: Sat, 16 Apr 2022 13:41:15 +0000
Message-ID: <165743.rc851629074@nixpkgs.nixlore.dev>
In-Reply-To: <165743.rc846187638@nixpkgs.nixlore.dev>
References: <165743@nixpkgs.nixlore.dev> <165743.rc846187638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165743#discussion_r851629074
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-valley/default.nix b/pkgs/applications/graphics/unigine-valley/default.nix
> @@ -1,115 +1,130 @@
> [...]
> +    install -m 0755 bin/libGPUMonitor_${arch}.so $instdir/bin
> +    install -m 0755 bin/libQt{Core,Gui,Network,WebKit,Xml}Unigine_${arch}.so.4 $instdir/bin
> +    install -m 0755 bin/libUnigine_${arch}.so $instdir/bin
> +    install -m 0755 bin/valley_${arch} $instdir/bin
> +    install -m 0755 valley $instdir
> +    # Install other files
> +    cp -R data documentation $instdir
> +    # Install and wrap executable

restored
