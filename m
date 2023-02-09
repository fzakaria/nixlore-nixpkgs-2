From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Thu, 09 Feb 2023 00:09:38 +0000
Message-ID: <215170.rc1100818480@nixpkgs.nixlore.dev>
In-Reply-To: <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1100818480
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/structorizer/default.nix b/pkgs/applications/graphics/structorizer/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    cd src/lu/fisch/structorizer/gui
> +    install -D icons/000_structorizer.png $out/share/icons/hicolor/16x16/apps/structorizer.png
> +    install -D icons_24/000_structorizer.png $out/share/icons/hicolor/24x24/apps/structorizer.png
> +    install -D icons_32/000_structorizer.png $out/share/icons/hicolor/32x32/apps/structorizer.png
> +    install -D icons_48/000_structorizer.png $out/share/icons/hicolor/48x48/apps/structorizer.png
> +    install -D icons_64/000_structorizer.png $out/share/icons/hicolor/64x64/apps/structorizer.png
> +    install -D icons_128/000_structorizer.png $out/share/icons/hicolor/128x128/apps/structorizer.png
> +    install -D icons_256/000_structorizer.png $out/share/icons/hicolor/256x256/apps/structorizer.png

you could consider doing this in a for loop, i'm not sure whether it's worth it though.
