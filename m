From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Thu, 03 Nov 2022 23:19:04 +0000
Message-ID: <191768.rc1013480486@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc1013478050@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc1013478050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1013480486
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-image-renderer.nix b/nixos/modules/services/monitoring/grafana-image-renderer.nix
> @@ -106,9 +106,9 @@ in {
>        }
>      ];
>  
> -    services.grafana.extraOptions = mkIf cfg.provisionGrafana {

Ah, once we've fixed the `extraOptions`, other old options bring an error message showing the hierarchical structure to be used, that's great, too bad the `extraOptions` error came first alone.
