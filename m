From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Sun, 14 Aug 2022 04:39:18 +0000
Message-ID: <181013.rc945227798@nixpkgs.nixlore.dev>
In-Reply-To: <181013.rc945221780@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.rc945221780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r945227798
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +          If this option is disabled, then you must provide your own certificate
> +          and place it in the service's configuration directory for the peroxide service
> +          to start.
> +        '';
> +      };
> +
> +      organization = mkOption {

Done.
