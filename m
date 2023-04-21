From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Fri, 21 Apr 2023 11:24:24 +0000
Message-ID: <226830.rc1173657371@nixpkgs.nixlore.dev>
In-Reply-To: <226830.patch.40136a1f7f3c@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.patch.40136a1f7f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1173657371
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/birdwatcher.nix b/nixos/modules/services/networking/birdwatcher.nix
> @@ -0,0 +1,131 @@
> [...]
> +        type = types.listOf types.str;
> +        example = [ "-worker-pool-size 16" "-6" ];
> +        description = lib.mdDoc ''
> +          Flags to append to the program call
> +        '';
> +      };
> +
> +      settings = mkOption {

This could be cheaply modified into RFC42 via a (INI?) settings generator I suppose?
