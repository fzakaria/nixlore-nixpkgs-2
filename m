From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 20 Jul 2020 23:14:57 +0000
Message-ID: <92106.rc457743625@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc457288695@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc457288695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r457743625
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -1,52 +1,58 @@
> [...]
>      services.transmission = {
> -      enable = mkOption {
> -        type = types.bool;
> -        default = false;
> -        description = ''
> -          Whether or not to enable the headless Transmission BitTorrent daemon.
> +      enable = mkEnableOption ''
> +        Whether or not to enable the headless Transmission BitTorrent daemon.

Thanks, I've fixed the description accordingly.
