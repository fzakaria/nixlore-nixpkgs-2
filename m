From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fnvhash: init at 0.1.0
Date: Sun, 17 Jan 2021 09:48:25 +0000
Message-ID: <109535.rc559119875@nixpkgs.nixlore.dev>
In-Reply-To: <109535.rc558940256@nixpkgs.nixlore.dev>
References: <109535@nixpkgs.nixlore.dev> <109535.rc558940256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109535#discussion_r559119875
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -350,7 +350,7 @@
>      "hlk_sw16" = ps: with ps; [ ]; # missing inputs: hlk-sw16
>      "home_connect" = ps: with ps; [ aiohttp-cors ]; # missing inputs: homeconnect
>      "homeassistant" = ps: with ps; [ ];
> -    "homekit" = ps: with ps; [ HAP-python pyqrcode aiohttp-cors ha-ffmpeg zeroconf ]; # missing inputs: PyTurboJPEG base36 fnvhash
> +    "homekit" = ps: with ps; [ HAP-python pyqrcode aiohttp-cors fnvhash ha-ffmpeg zeroconf ]; # missing inputs: PyTurboJPEG base36

Yes, it was introduced with https://github.com/NixOS/nixpkgs/pull/109530
