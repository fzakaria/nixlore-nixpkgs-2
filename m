From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sun, 04 Sep 2022 03:13:11 +0000
Message-ID: <189635.rc962233421@nixpkgs.nixlore.dev>
In-Reply-To: <189635.patch.c2563fe47629@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev> <189635.patch.c2563fe47629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#discussion_r962233421
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -0,0 +1,320 @@
> [...]
> +        description = "Create the database and database user locally.";
> +      };
> +    };
> +
> +    settings = mkOption {
> +      type = with types; (attrsOf (oneOf [ bool int str ]));
> +      default = { };
> +      description = lib.mdDoc "Dolibarr settings, see <> for details.";

Any details here?
