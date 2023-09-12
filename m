From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 22:09:11 +0000
Message-ID: <254647.rc1323650392@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1323586137@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1323586137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323650392
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -379,6 +380,52 @@ in {
> [...]
> +                mac-address-blacklist = "";
> +                mode = "infrastructure";
> +                ssid = "Home Wi-Fi";
> +              };
> +              wifi-security = {
> +                auth-alg = "open";
> +                key-mgmt = "wpa-psk";
> +                psk = "$PASSWORD";

> etct, right? Maybe then $PASSWORD is not an optimal example?

yeah you are right, I'll change that. 

> An alternative would be one environment file per profile. Not sure …

then we would need one unit per connection which doesn't seem ideal
