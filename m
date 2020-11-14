From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plik: init at 1.3.1
Date: Sat, 14 Nov 2020 01:36:40 +0000
Message-ID: <103705.rc523334936@nixpkgs.nixlore.dev>
In-Reply-To: <103705.r530525104@nixpkgs.nixlore.dev>
References: <103705@nixpkgs.nixlore.dev> <103705.r530525104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103705#discussion_r523334936
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -347,6 +347,7 @@ in
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
>        # shadow = 318; # unused
> +      plikd = 319;

[Don't assign static ids](https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md). I think `DynamicUser` would be a good fit here.
