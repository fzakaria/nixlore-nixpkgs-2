From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 12 Feb 2021 20:02:34 +0000
Message-ID: <110615.rc575489652@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc571177489@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc571177489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r575489652
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -0,0 +1,265 @@
> [...]
> +
> +      config = mkOption {
> +        type = types.attrs;
> +        description = ''
> +          Configuration for the pipewire daemon.
> +        '';
> +        default = {
> +          properties = {

cc @jansol is there a motivation behind this?
