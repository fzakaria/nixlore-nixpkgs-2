From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 05 Feb 2021 18:47:54 +0000
Message-ID: <110615.rc571177489@nixpkgs.nixlore.dev>
In-Reply-To: <110615.patch.b9b9fff6d665@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.patch.b9b9fff6d665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r571177489
X-GitHub-Login: collares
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

This is somewhat different from `pipewire.conf.in`, which only sets `link.max-buffers = 16` and does not touch the quantum.
