From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Sat, 27 Feb 2021 20:18:37 +0000
Message-ID: <106492.rc584185934@nixpkgs.nixlore.dev>
In-Reply-To: <106492.rc582338477@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev> <106492.rc582338477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#discussion_r584185934
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -649,6 +650,7 @@ in
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
>        shadow = 318;
> +      peertube = 319;

I think in this case it would be hard, because the user needs to externally set the permission of some directories to be owned accessible by that user. I don't intend to do the full PeerTube configuration in the nixos module.
