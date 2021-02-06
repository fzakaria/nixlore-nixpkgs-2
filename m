From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 06 Feb 2021 08:09:56 +0000
Message-ID: <110615.rc571383071@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc570794930@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc570794930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r571383071
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
> @@ -0,0 +1,336 @@
> [...]
> +        type = types.attrs;
> +        description = ''
> +          Configuration for the bluez5 monitor.
> +        '';
> +        default = {
> +          # bluez-monitor config file
> +          properties = {
> +            # msbc is not expected to work on all headset + adapter combinations.

@jansol No, not directly but you can use lib.mkOption with type lib.bool.
