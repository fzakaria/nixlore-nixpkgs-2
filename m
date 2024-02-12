From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: init package and module at 0.22.1
Date: Mon, 12 Feb 2024 17:44:14 +0000
Message-ID: <258030.rc1486548575@nixpkgs.nixlore.dev>
In-Reply-To: <258030.rc1367980088@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev> <258030.rc1367980088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030#discussion_r1486548575
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,95 @@
> [...]
> +      };
> +
> +      ip = mkOption {
> +        type = types.str;
> +        default = "0.0.0.0";
> +        example = "::1";
> +        description = "The ip that the server should bind to.";
> +      };

no, only ip addresses
https://github.com/stashapp/stash/blob/e9703e9a6ef471aa28904383cdd47b7116ec27b5/internal/manager/config/init.go#L25
