From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Tue, 02 May 2023 09:39:28 +0000
Message-ID: <195082.rc1182324438@nixpkgs.nixlore.dev>
In-Reply-To: <195082.rc1181996921@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.rc1181996921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r1182324438
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
> @@ -0,0 +1,310 @@
> [...]
> +let
> +  cfg = config.services.system76-scheduler;
> +
> +  inherit (builtins) concatStringsSep map toString attrNames;
> +  inherit (lib) boolToString types mkOption literalExpression mdDoc optional mkIf mkMerge;
> +  inherit (types) nullOr listOf bool int ints float str enum;
> +
> +  latencyProfile = { latency

It definitely is, but why "hopelessly"?  Is it the overall approach, my lacking FP chops, the Nix language limitations, all of the above?
