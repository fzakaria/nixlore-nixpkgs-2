From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Fri, 07 Jan 2022 12:16:15 +0000
Message-ID: <153825.rc780228219@nixpkgs.nixlore.dev>
In-Reply-To: <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780228219
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,88 @@
> [...]
> +        '';
> +        description = "Reference: https://goteleport.com/docs/setup/reference/config/";
> +      };
> +
> +      debug.enable = mkEnableOption "debug.";
> +
> +      diag = {
> +        enable = mkEnableOption "endpoints for monitoring purposes. Details: https://goteleport.com/docs/setup/admin/troubleshooting/#troubleshooting";

Bonus points for making clickable links!
