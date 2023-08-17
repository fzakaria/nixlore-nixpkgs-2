From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update default.nix
Date: Thu, 17 Aug 2023 02:47:17 +0000
Message-ID: <249664.rc1296615543@nixpkgs.nixlore.dev>
In-Reply-To: <249664.patch.9eb5757ee301@nixpkgs.nixlore.dev>
References: <249664@nixpkgs.nixlore.dev> <249664.patch.9eb5757ee301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249664#discussion_r1296615543
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -60,7 +60,6 @@ in {
>      config = mkOption {
>        type = attrsOf (nullOr (oneOf [ bool int str ]));
>        default = {
> -        config = {
>            ROCKET_ADDRESS = "::1"; # default to localhost
>            ROCKET_PORT = 8222;
>          };

You missed the closing brace. Make sure you test your changes.
