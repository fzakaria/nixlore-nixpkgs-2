From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/grub: Fixes to allow flicker-free boot, themes and bug fixes
Date: Wed, 02 Aug 2023 01:26:25 +0000
Message-ID: <220263.rc1281288295@nixpkgs.nixlore.dev>
In-Reply-To: <220263.rc1150505450@nixpkgs.nixlore.dev>
References: <220263@nixpkgs.nixlore.dev> <220263.rc1150505450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220263#discussion_r1281288295
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -450,6 +451,26 @@ in
> [...]
>  
> +      timeoutStyle = mkOption {
> +        default = "menu";
> +        type = types.enum [ "menu" "countdown" "hidden" ];
> +        description = lib.mdDoc ''
> +           - `menu` shows the menu.
> +           - `countdown` uses a text-mode countdown.
> +           - `hidden` hides GRUB entirely.

See additions under this comment
