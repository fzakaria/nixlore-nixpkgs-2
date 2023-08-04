From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 04 Aug 2023 17:21:27 +0000
Message-ID: <247118.rc1284677318@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1284677318
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,336 @@
> [...]
> +        EnvironmentFile = [ ];
> +        ExecStart = ''
> +          ${cfg.package}/bin/netbird-mgmt management \
> +            --config ${stateDir}/config.json \
> +            --idp-sign-key-refresh-enabled \
> +            --port ${builtins.toString cfg.ports.management} \
> +            --log-file console \
> +            --log-level DEBUG

same comment on debug logging as above
