From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Wed, 21 Jul 2021 01:49:44 +0000
Message-ID: <130617.rc673602745@nixpkgs.nixlore.dev>
In-Reply-To: <130617.rc672737170@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev> <130617.rc672737170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#discussion_r673602745
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -347,6 +347,7 @@ in
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
>        # shadow = 318; # unused
> +      moonraker = 319;

Moonraker keeps its own database and also requires read-write privileges to a persistent directory.
