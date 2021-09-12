From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Spark: init module
Date: Sun, 12 Sep 2021 15:42:19 +0000
Message-ID: <137429.rc706855803@nixpkgs.nixlore.dev>
In-Reply-To: <137429.rc706825215@nixpkgs.nixlore.dev>
References: <137429@nixpkgs.nixlore.dev> <137429.rc706825215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137429#discussion_r706855803
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/spark/default.nix b/nixos/modules/services/cluster/spark/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +{
> +  options = {
> +    services.spark = {
> +      master = {
> +        enable = mkEnableOption "Enable spark master service";
> +        bind = mkOption {
> +          type = types.str;
> +          description = "Address the spark master binds to";

Updated all descriptions.
