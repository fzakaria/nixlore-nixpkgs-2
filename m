From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] home-assistant: 2022.10.5 -> 2022.11.1
Date: Sat, 05 Nov 2022 11:54:52 +0000
Message-ID: <199610.rc1014625758@nixpkgs.nixlore.dev>
In-Reply-To: <199610.patch.521dc77a2a9a@nixpkgs.nixlore.dev>
References: <199610@nixpkgs.nixlore.dev> <199610.patch.521dc77a2a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199610#discussion_r1014625758
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1657,7 +1720,7 @@
>        aiolifx
>        aiolifx-effects
>        ifaddr
> -    ];
> +    ]; # missing inputs: aiolifx_themes

@netixx @lukegb We're one package short for lifx support in this release.
