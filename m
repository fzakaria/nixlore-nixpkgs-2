From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-initrd-ng: use goblin instead of shelling out to patchelf and friends
Date: Mon, 01 Aug 2022 15:06:30 +0000
Message-ID: <183941.rc934636542@nixpkgs.nixlore.dev>
In-Reply-To: <183941.rc933878112@nixpkgs.nixlore.dev>
References: <183941@nixpkgs.nixlore.dev> <183941.rc933878112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183941#discussion_r934636542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -169,6 +169,19 @@ in {
>        default = [];
>      };
>  
> +    strip = mkOption {

Why do we need an option for this at all? When would I want to turn this off?
