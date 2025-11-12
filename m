From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Wed, 12 Nov 2025 19:36:40 +0000
Message-ID: <209181.rc2519552242@nixpkgs.nixlore.dev>
In-Reply-To: <209181.rc2410231906@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.rc2410231906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r2519552242
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fishnet.nix b/nixos/modules/services/misc/fishnet.nix
> @@ -0,0 +1,141 @@
> [...]
> +  cfg = config.services.fishnet;
> +
> +  format = pkgs.formats.ini {
> +    # Skip null values.
> +    mkKeyValue = k: v: if v == null then "" else lib.generators.mkKeyValueDefault { } "=" k v;
> +  };
> +in
> +with lib;

Done.


Thanks for the review!
