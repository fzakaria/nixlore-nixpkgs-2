From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 14 Jul 2021 08:12:06 +0000
Message-ID: <130105.rc669390877@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc668896631@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc668896631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r669390877
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    libdrm
> +    libuuid
> +    libXdamage
> +    libX11
> +    libXScrnSaver
> +    libXtst
> +    libxcb
> +    libxshmfence

When I remove that, I get ```/home/mh/.nix-profile/bin/aetherp2p: error while loading shared libraries: libxkbcommon.so.0: cannot open shared object file: No such file or directory```. So I guess it is necessary. Of course I have no clue what `nativeBuildInputs` are because the Nix build system just confuses me most of the time.
