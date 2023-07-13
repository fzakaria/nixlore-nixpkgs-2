From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterspades: init at 0.1.5
Date: Thu, 13 Jul 2023 20:57:42 +0000
Message-ID: <228973.rc1263048345@nixpkgs.nixlore.dev>
In-Reply-To: <228973.rc1263033061@nixpkgs.nixlore.dev>
References: <228973@nixpkgs.nixlore.dev> <228973.rc1263033061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228973#discussion_r1263048345
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/betterspades/default.nix b/pkgs/games/betterspades/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +    cp ${srcs."microui.h"} source/src/microui.h
> +  '';
> +
> +  postInstall = ''
> +      cd $out
> +      rm -rf -- cache/ include/ lib/ logs/ screenshots/ config.ini
> +      mkdir -p -- bin
> +      mv -- client bin/.betterspades-wrapped

So, what file name should I use?
