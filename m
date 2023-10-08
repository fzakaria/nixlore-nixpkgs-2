From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-autorandr: init at 0.0.2
Date: Sun, 08 Oct 2023 21:35:12 +0000
Message-ID: <259784.rc1349780315@nixpkgs.nixlore.dev>
In-Reply-To: <259784.patch.d147d7feed63@nixpkgs.nixlore.dev>
References: <259784@nixpkgs.nixlore.dev> <259784.patch.d147d7feed63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1349780315
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/spice-autorandr.nix b/nixos/modules/services/misc/spice-autorandr.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +let
> +  cfg = config.services.spice-autorandr;
> +in
> +{
> +  options = {
> +    services.spice-autorandr = {
> +      enable = lib.mkEnableOption (lib.mdDoc "Enable spice-autorandr service that will automatically resize display to match SPICE client window size.");

This "Enable" prefix is redundant because `mkEnableOption` will already include that for you.
