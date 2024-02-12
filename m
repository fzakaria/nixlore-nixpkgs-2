From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 12 Feb 2024 17:00:50 +0000
Message-ID: <216245.rc1486497786@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1485462902@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1485462902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1486497786
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,62 @@
> [...]
> +    services.linux-enable-ir-emitter = {
> +      enable = mkEnableOption (mdDoc "") // {
> +        description = mdDoc ''
> +          Whether to enable IR emitter hardware. Designed to be used with the
> +          Howdy facial authentication. After enabling the service, configure
> +          the emitter with `sudo linux-enable-ir-emitter configure`.
> +        '';
> +      };

It was a suggestion from long ago. I can revert to using `mkEnableOption "IR emitter hardware. ..."`.
