From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.digi-xbee: 1.3.0 -> 1.4.0
Date: Sat, 20 Mar 2021 10:29:32 +0000
Message-ID: <116828.rc598093928@nixpkgs.nixlore.dev>
In-Reply-To: <116828.rc598078304@nixpkgs.nixlore.dev>
References: <116828@nixpkgs.nixlore.dev> <116828.rc598078304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116828#discussion_r598093928
X-GitHub-Login: dotlambda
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

I wonder why I changed the description at all.
