From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: set aggressive default values
Date: Mon, 15 Nov 2021 13:15:25 +0000
Message-ID: <125376.rc749316506@nixpkgs.nixlore.dev>
In-Reply-To: <125376.patch.04520439da06@nixpkgs.nixlore.dev>
References: <125376@nixpkgs.nixlore.dev> <125376.patch.04520439da06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125376#discussion_r749316506
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -29,23 +29,23 @@ in {
>  
>      maxFanSpeed = mkOption {
>        type = types.int;
> -      default = 6200;
> +      default = 6199;

Imo this should be left unset for auto-detection.
