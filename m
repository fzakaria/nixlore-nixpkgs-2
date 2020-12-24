From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Thu, 24 Dec 2020 14:08:50 +0000
Message-ID: <107505.rc548540258@nixpkgs.nixlore.dev>
In-Reply-To: <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r548540258
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lotide.nix b/nixos/modules/services/web-apps/lotide.nix
> @@ -0,0 +1,104 @@
> [...]
> +      description = "Credentials for database connection.";
> +      example = "postgresql://user:passwort@somehost:5432/databasename";
> +    };
> +
> +    hostUrlActivityPub = mkOption {
> +      default = null;
> +      type = types.string;
> +      description = "If using the recommended proxy setup, set this to your root address";

Please consistently use a trailing period for all descriptions, except for those with `mkEnableOption`.
