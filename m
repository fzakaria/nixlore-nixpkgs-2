From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Tue, 21 Nov 2023 02:26:41 +0000
Message-ID: <249670.rc1399955852@nixpkgs.nixlore.dev>
In-Reply-To: <249670.rc1398715037@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev> <249670.rc1398715037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#discussion_r1399955852
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapQtAppsHook
> +    cmake
> +    pkg-config
> +    qtbase
> +    qtwebengine

Awesome, makes sense. Is it worth it to use `strictDeps = true` in general, or specifically for this package?
