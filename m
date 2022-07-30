From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-initrd-ng: use goblin instead of shelling out to patchelf and friends
Date: Sat, 30 Jul 2022 19:05:24 +0000
Message-ID: <183941.rc933878112@nixpkgs.nixlore.dev>
In-Reply-To: <183941.patch.6fc909a1cc89@nixpkgs.nixlore.dev>
References: <183941@nixpkgs.nixlore.dev> <183941.patch.6fc909a1cc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183941#discussion_r933878112
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -169,6 +169,19 @@ in {
>        default = [];
>      };
>  
> +    strip = mkOption {

This doesn't appear to be getting passed to the `makeInitrdNG`, does it?
