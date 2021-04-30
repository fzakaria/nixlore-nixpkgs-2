From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Fri, 30 Apr 2021 14:48:03 +0000
Message-ID: <120568.rc623936375@nixpkgs.nixlore.dev>
In-Reply-To: <120568.rc623824159@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.rc623824159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r623936375
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,88 @@
> [...]
> +    stateDir = mkOption {
> +      default = "AdGuardHome";
> +      type = str;
> +      description = ''
> +        Directory below <literal>/var/lib</literal> to store AdGuard Home's data
> +        and configuration."
> +      '';
> +    };

[A](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/monitoring/prometheus/default.nix) [few](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/gotify-server.nix) [other](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/calibre-web.nix) [modules](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/logging/journalbeat.nix) make it configurable so I wasn't sure if there was some sort of convention, but I'm happy to fix it to `/var/lib/AdGuardHome`.
