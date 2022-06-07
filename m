From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-mimir: fix package name in module
Date: Tue, 07 Jun 2022 10:53:59 +0000
Message-ID: <176635.rc891071199@nixpkgs.nixlore.dev>
In-Reply-To: <176635.rc890865129@nixpkgs.nixlore.dev>
References: <176635@nixpkgs.nixlore.dev> <176635.rc890865129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176635#discussion_r891071199
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/mimir.nix b/nixos/modules/services/monitoring/mimir.nix
> @@ -29,7 +29,7 @@ in {
>  
>    config = mkIf cfg.enable {
>      # for mimirtool
> -    environment.systemPackages = [ pkgs.mimir ];
> +    environment.systemPackages = [ pkgs.grafana-mimir ];

ok I switched the name everywhere to mimir and added an alias for it.
Let me know if I misunderstood you.
