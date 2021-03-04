From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 08:06:06 +0000
Message-ID: <115016.rc587241660@nixpkgs.nixlore.dev>
In-Reply-To: <115016.rc586826352@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev> <115016.rc586826352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#discussion_r587241660
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -860,7 +868,7 @@
>      "tradfri" = ps: with ps; [ ]; # missing inputs: pytradfri[async]
>      "trafikverket_train" = ps: with ps; [ pytrafikverket ];
>      "trafikverket_weatherstation" = ps: with ps; [ pytrafikverket ];
> -    "transmission" = ps: with ps; [ transmissionrpc ];
> +    "transmission" = ps: with ps; [ ]; # missing inputs: transmissionrpc

I actually had to downgrade 3.2.2 back to 0.11 because it no longer worked. Is there a way to re-introduce the old version of this library just for home-assistant?
