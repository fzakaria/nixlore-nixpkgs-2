From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.digi-xbee: 1.3.0 -> 1.4.0
Date: Sat, 20 Mar 2021 07:44:11 +0000
Message-ID: <116828.rc598078304@nixpkgs.nixlore.dev>
In-Reply-To: <116828.patch.cac58fc23596@nixpkgs.nixlore.dev>
References: <116828@nixpkgs.nixlore.dev> <116828.patch.cac58fc23596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116828#discussion_r598078304
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digi-xbee/default.nix b/pkgs/development/python-modules/digi-xbee/default.nix
> @@ -2,21 +2,39 @@
> [...]
> +    "digi.xbee.sender"
> +    "digi.xbee.serial"
> +    "digi.xbee.xsocket"
> +  ];
> +
>    meta = with lib; {
> -    description = "Python library to interact with Digi International's XBee radio frequency modules";
> +    description = "Python library to interact with Digi International's XBee radio frequencys";

```suggestion
    description = "Python library to interact with Digi International's XBee radio frequencies";
```
