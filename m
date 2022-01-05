From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: set aggressive default values
Date: Wed, 05 Jan 2022 08:02:07 +0000
Message-ID: <125376.rc778613111@nixpkgs.nixlore.dev>
In-Reply-To: <125376.rc749316831@nixpkgs.nixlore.dev>
References: <125376@nixpkgs.nixlore.dev> <125376.rc749316831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125376#discussion_r778613111
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -29,23 +29,23 @@ in {
> [...]
>          The maximum fan speed.
>        '';
>      };
>  
>      lowTemp = mkOption {
>        type = types.int;
> -      default = 63;
> +      default = 55;

I have no idea about M1. I have Macbook Pro from 2014 and that has the issue. I will refactor the module so I am closing this for now.
