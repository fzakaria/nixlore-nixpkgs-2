From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: add configDir option
Date: Tue, 30 Nov 2021 08:54:44 +0000
Message-ID: <147248.rc759055823@nixpkgs.nixlore.dev>
In-Reply-To: <147248.rc759027972@nixpkgs.nixlore.dev>
References: <147248@nixpkgs.nixlore.dev> <147248.rc759027972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147248#discussion_r759055823
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -130,6 +141,26 @@ in {
> [...]
> +          Its value is the absolute path and must be readable by netdata.
> +          Cannot be combined with configText.
> +        '';
> +        example = literalExpression ''
> +          "health_alarm_notify.conf" = pkgs.writeText "health_alarm_notify.conf" '''
> +            sendmail="/path/to/sendmail"
> +          ''';
> +          "health.d" = "/run/secrets/netdata/health.d";

Fixed, thanks!
