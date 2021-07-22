From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at version 41.7.0.19440
Date: Thu, 22 Jul 2021 00:36:15 +0000
Message-ID: <129851.rc674430988@nixpkgs.nixlore.dev>
In-Reply-To: <129851.patch.29d6b2257a6e@nixpkgs.nixlore.dev>
References: <129851@nixpkgs.nixlore.dev> <129851.patch.29d6b2257a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129851#discussion_r674430988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  buildInputs = [ alsa-lib at-spi2-atk at-spi2-core atk cups dbus expat
> +                  fontconfig freetype glib harfbuzz lshw mesa nspr nss pango
> +                  zlib libdrm libgcrypt libglvnd libkrb5 libpulseaudio libsecret
> +                  udev libxcb libxkbcommon libX11 libXcomposite libXcursor
> +                  libXdamage libXext libXfixes libXi libXrandr libXrender
> +                  libXtst libxshmfence xcbutil xcbutilimage xcbutilkeysyms
> +                  xcbutilrenderutil xcbutilwm p7zip]
> +        ++ optional enableWayland wayland;

Please format this with nixpkgs-fmt.
