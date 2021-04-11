From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyruckus: init at 0.14
Date: Sun, 11 Apr 2021 23:19:09 +0000
Message-ID: <118935.rc611260111@nixpkgs.nixlore.dev>
In-Reply-To: <118935.rc611056844@nixpkgs.nixlore.dev>
References: <118935@nixpkgs.nixlore.dev> <118935.rc611056844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118935#discussion_r611260111
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -705,7 +705,7 @@
>      "rpi_rf" = ps: with ps; [ ]; # missing inputs: rpi-rf
>      "rss_feed_template" = ps: with ps; [ aiohttp-cors ];
>      "rtorrent" = ps: with ps; [ ];
> -    "ruckus_unleashed" = ps: with ps; [ ]; # missing inputs: pyruckus
> +    "ruckus_unleashed" = ps: with ps; [ pyruckus ];

Still interested in why the fail.
