From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-mainline: 482 -> 517 && yuzu-ea: init at 1377
Date: Mon, 25 Jan 2021 21:44:21 +0000
Message-ID: <110810.rc564064043@nixpkgs.nixlore.dev>
In-Reply-To: <110810.patch.44f4a61fc762@nixpkgs.nixlore.dev>
References: <110810@nixpkgs.nixlore.dev> <110810.patch.44f4a61fc762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110810#discussion_r564064043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu/base.nix b/pkgs/misc/emulators/yuzu/base.nix
> @@ -0,0 +1,66 @@
> [...]
> +    fmt
> +    SDL2
> +    udev
> +    libusb1
> +    ffmpeg
> +  ];
> +
> +  cmakeFlags = [ "-DENABLE_QT_TRANSLATION=ON" "-DYUZU_USE_QT_WEB_ENGINE=ON" "-DUSE_DISCORD_PRESENCE=ON" ];

```suggestion
  cmakeFlags = [
    "-DENABLE_QT_TRANSLATION=ON"
    "-DYUZU_USE_QT_WEB_ENGINE=ON"
    "-DUSE_DISCORD_PRESENCE=ON"
  ];
```
