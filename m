From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Various improvements (package, module, and documentation)
Date: Thu, 06 May 2021 14:14:26 +0000
Message-ID: <121925.rc627459682@nixpkgs.nixlore.dev>
In-Reply-To: <121925.patch.dd9774638836@nixpkgs.nixlore.dev>
References: <121925@nixpkgs.nixlore.dev> <121925.patch.dd9774638836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121925#discussion_r627459682
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -38,9 +38,7 @@ in {
>        Sway, the i3-compatible tiling Wayland compositor. You can manually launch
>        Sway by executing "exec sway" on a TTY. Copy /etc/sway/config to
>        ~/.config/sway/config to modify the default configuration. See
> -      https://github.com/swaywm/sway/wiki and "man 5 sway" for more information.
> -      Please have a look at the "extraSessionCommands" example for running
> -      programs natively under Wayland'';

Reason for removal: Most applications should default to Wayland by now.
