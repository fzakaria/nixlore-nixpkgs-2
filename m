From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Wed, 03 Mar 2021 22:02:39 +0000
Message-ID: <115016.rc586826352@nixpkgs.nixlore.dev>
In-Reply-To: <115016.patch.9ad62a752e5a@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev> <115016.patch.9ad62a752e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#discussion_r586826352
X-GitHub-Login: fabaff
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

Looks like that the package was [updated](https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/development/python-modules/transmission-rpc) (from 0.11 to 3.2.2) and renamed in #112237.

 I think that without some feedback of transmission users it's hard to tell with the integration will work with 3.2.2.
