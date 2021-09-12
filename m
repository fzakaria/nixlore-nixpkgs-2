From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Spark: init module
Date: Sun, 12 Sep 2021 11:50:12 +0000
Message-ID: <137429.rc706825371@nixpkgs.nixlore.dev>
In-Reply-To: <137429.patch.71d15cf81660@nixpkgs.nixlore.dev>
References: <137429@nixpkgs.nixlore.dev> <137429.patch.71d15cf81660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137429#discussion_r706825371
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/spark/default.nix b/nixos/modules/services/cluster/spark/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +        enable = mkEnableOption "Enable spark master service";
> +        bind = mkOption {
> +          type = types.str;
> +          description = "Address the spark master binds to";
> +          default = "127.0.0.1";
> +          example = "0.0.0.0";
> +        };
> +        restartIfChanged  = mkOption {

Why is someone going to change this? Is it more of an advanced feature?
