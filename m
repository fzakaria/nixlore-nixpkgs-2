From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: update component-packages
Date: Wed, 20 Oct 2021 14:06:12 +0000
Message-ID: <142362.rc732815229@nixpkgs.nixlore.dev>
In-Reply-To: <142362.patch.690963072fd2@nixpkgs.nixlore.dev>
References: <142362@nixpkgs.nixlore.dev> <142362.patch.690963072fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142362#discussion_r732815229
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -151,7 +151,7 @@
>      "cover" = ps: with ps; [ ];
>      "cppm_tracker" = ps: with ps; [ ]; # missing inputs: clearpasspy
>      "cpuspeed" = ps: with ps; [ py-cpuinfo ];
> -    "crownstone" = ps: with ps; [ aiohttp-cors pyserial pyudev ]; # missing inputs: crownstone-cloud crownstone-sse crownstone-uart
> +    "crownstone" = ps: with ps; [ aiohttp-cors crownstone-cloud crownstone-sse crownstone-uart pyserial pyudev ];

This is already part of #142020.
