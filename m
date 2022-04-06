From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] home-assistant: 2022.3.8 -> 2022.4.0
Date: Wed, 06 Apr 2022 18:26:49 +0000
Message-ID: <167560.rc844259331@nixpkgs.nixlore.dev>
In-Reply-To: <167560.patch.98df8103d238@nixpkgs.nixlore.dev>
References: <167560@nixpkgs.nixlore.dev> <167560.patch.98df8103d238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167560#discussion_r844259331
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -76,30 +77,25 @@
> [...]
>      "blueprint" = ps: with ps; [ ];
>      "bluesound" = ps: with ps; [ xmltodict ];
>      "bluetooth_le_tracker" = ps: with ps; [ pygatt ];
> -    "bluetooth_tracker" = ps: with ps; [ bt-proximity pybluez ];
> -    "bme280" = ps: with ps; [ bme280spi i2csense smbus-cffi ];
> -    "bme680" = ps: with ps; [ bme680 smbus-cffi ];
> -    "bmp280" = ps: with ps; [ ]; # missing inputs: RPi.GPIO adafruit-circuitpython-bmp280
> +    "bluetooth_tracker" = ps: with ps; [ bt-proximity ]; # missing inputs: pybluez

There's something wrong. Why is pybluez missing?
