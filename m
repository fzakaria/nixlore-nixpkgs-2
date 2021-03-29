From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ombi: init at 4.0.1292
Date: Mon, 29 Mar 2021 22:41:07 +0000
Message-ID: <117946.rc603659608@nixpkgs.nixlore.dev>
In-Reply-To: <117946.patch.a364121ef903@nixpkgs.nixlore.dev>
References: <117946@nixpkgs.nixlore.dev> <117946.patch.a364121ef903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117946#discussion_r603659608
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
> @@ -0,0 +1,76 @@
> [...]
> +in {
> +  options = {
> +    services.ombi = {
> +      enable = mkEnableOption "Ombi";
> +
> +      dataDir = mkOption {
> +        type = types.str;
> +        default = "/var/lib/ombi/.config/Ombi";

`/var/lib/ombi` seems like a more reasonable default, no?
