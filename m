From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 2021.12.7 -> 2021.12.8
Date: Wed, 05 Jan 2022 15:01:51 +0000
Message-ID: <153599.rc778889878@nixpkgs.nixlore.dev>
In-Reply-To: <153599.patch.feb634ba0c13@nixpkgs.nixlore.dev>
References: <153599@nixpkgs.nixlore.dev> <153599.patch.feb634ba0c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153599#discussion_r778889878
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -217,7 +217,6 @@
>      "eddystone_temperature" = ps: with ps; [ construct ]; # missing inputs: beacontools[scan]
>      "edimax" = ps: with ps; [ pyedimax ];
>      "edl21" = ps: with ps; [ pysml ];
> -    "ee_brightbox" = ps: with ps; [ eebrightbox ];

```
homeassistant/components/ee_brightbox/manifest.json
4:  "disabled": "Library has incompatible requirements.",
```
