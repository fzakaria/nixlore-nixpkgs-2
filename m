From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 03 Dec 2020 11:49:40 +0000
Message-ID: <105739.rc535154305@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc534900691@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc534900691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r535154305
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -649,6 +650,7 @@ in
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
>        shadow = 318;
> +      nomad = 319;

@lovesegfault see https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md for details.
