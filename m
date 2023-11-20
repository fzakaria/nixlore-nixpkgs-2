From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Mon, 20 Nov 2023 06:36:55 +0000
Message-ID: <249670.rc1398715037@nixpkgs.nixlore.dev>
In-Reply-To: <249670.patch.a09acf2903ea@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev> <249670.patch.a09acf2903ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#discussion_r1398715037
X-GitHub-Login: Artturin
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

This should be in buildInputs if no binaries from it are used during the build
