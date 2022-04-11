From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: handle packages with extra requirements
Date: Mon, 11 Apr 2022 20:53:20 +0000
Message-ID: <167630.rc847727102@nixpkgs.nixlore.dev>
In-Reply-To: <167630.rc845678036@nixpkgs.nixlore.dev>
References: <167630@nixpkgs.nixlore.dev> <167630.rc845678036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167630#discussion_r847727102
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -94,7 +94,7 @@
>      "bloomsky" = ps: with ps; [ ];
>      "blueprint" = ps: with ps; [ ];
>      "bluesound" = ps: with ps; [ xmltodict ];
> -    "bluetooth_le_tracker" = ps: with ps; [ pygatt ];
> +    "bluetooth_le_tracker" = ps: with ps; [ pygatt pygatt.extras-require.GATTTOOL ];

Merging in a bit so I can continue updating home-assistant (two minor releases) based on these changes.
