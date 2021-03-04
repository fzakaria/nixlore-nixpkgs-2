From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 08:14:01 +0000
Message-ID: <115016.rc587246191@nixpkgs.nixlore.dev>
In-Reply-To: <115016.rc586926834@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev> <115016.rc586926834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#discussion_r587246191
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -120,13 +121,13 @@
> [...]
> +    "climacell" = ps: with ps; [ ]; # missing inputs: pyclimacell
>      "climate" = ps: with ps; [ ];
>      "cloud" = ps: with ps; [ aiohttp-cors hass-nabucasa ];
>      "cloudflare" = ps: with ps; [ pycfdns ];
>      "cmus" = ps: with ps; [ ]; # missing inputs: pycmus
>      "co2signal" = ps: with ps; [ ]; # missing inputs: co2signal
>      "coinbase" = ps: with ps; [ ]; # missing inputs: coinbase
> -    "coinmarketcap" = ps: with ps; [ coinmarketcap ];

See https://github.com/NixOS/nixpkgs/pull/115050
