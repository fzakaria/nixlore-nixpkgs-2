From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: set aggressive default values
Date: Mon, 15 Nov 2021 13:15:56 +0000
Message-ID: <125376.rc749316831@nixpkgs.nixlore.dev>
In-Reply-To: <125376.patch.04520439da06@nixpkgs.nixlore.dev>
References: <125376@nixpkgs.nixlore.dev> <125376.patch.04520439da06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125376#discussion_r749316831
X-GitHub-Login: toonn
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

I'm not sure it's wise to deviate from upstream's defaults. It's easy enough to configure as a user anyway?
