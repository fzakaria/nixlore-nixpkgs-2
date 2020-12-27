From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 14:14:48 +0000
Message-ID: <107654.rc549118288@nixpkgs.nixlore.dev>
In-Reply-To: <107654.rc549109005@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.rc549109005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549118288
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-registration.nix b/nixos/modules/services/misc/matrix-registration.nix
> @@ -0,0 +1,218 @@
> [...]
> +        --add-flags "--config-path='${matrix-registration-config}'"
> +    '';
> +  };
> +
> +in
> +{
> +  options.services.matrix-registration = {
> +    enable = mkEnableOption "Start Matrix Registration";

- `mkEnableOption` - do not end with a period, it is included already.
- `mkOption` - always end with a period, it is not included for you.
