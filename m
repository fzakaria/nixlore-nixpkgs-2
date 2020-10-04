From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: init at 3.8.0
Date: Sun, 04 Oct 2020 15:03:13 +0000
Message-ID: <99559.rc499256017@nixpkgs.nixlore.dev>
In-Reply-To: <99559.r501631647@nixpkgs.nixlore.dev>
References: <99559@nixpkgs.nixlore.dev> <99559.r501631647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99559#discussion_r499256017
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -347,6 +347,7 @@ in
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
>        # shadow = 318; # unused
> +      nzbhydra2 = 319;

Instead of this you should set `users.users.nzbhydra2.isSystemUser = true;`. See https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md for a full explanation.
