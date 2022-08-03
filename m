From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: 1.0.5 -> 1.0.6
Date: Wed, 03 Aug 2022 15:01:13 +0000
Message-ID: <184522.rc936775241@nixpkgs.nixlore.dev>
In-Reply-To: <184522.rc935336810@nixpkgs.nixlore.dev>
References: <184522@nixpkgs.nixlore.dev> <184522.rc935336810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184522#discussion_r936775241
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
> @@ -10,7 +10,7 @@ let
>        device = mkOption {
>          type = types.str;
>          example = "/dev/input/by-id/usb-0000_0000-event-kbd";
> -        description = "Path to the keyboard device.";
> +        description = "Path(s) to the keyboard device.";

it's reasonable to not support everything a piece of software supports outright in the module. in this case though it might still be possible if each path triggers the next, and the final path then triggers the service.
