From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: 1.0.5 -> 1.0.6
Date: Tue, 02 Aug 2022 09:38:07 +0000
Message-ID: <184522.rc935336810@nixpkgs.nixlore.dev>
In-Reply-To: <184522.patch.a5d4c197c0b0@nixpkgs.nixlore.dev>
References: <184522@nixpkgs.nixlore.dev> <184522.patch.a5d4c197c0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184522#discussion_r935336810
X-GitHub-Login: SuperSandro2000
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

That is not true. This is not a list or a multiline string. I wouldn't know how to add multiple paths here.
