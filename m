From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add `enableAgentMode` option
Date: Mon, 04 Dec 2023 18:22:36 +0000
Message-ID: <226923.rc1414316278@nixpkgs.nixlore.dev>
In-Reply-To: <226923.patch.5c6c35d0f807@nixpkgs.nixlore.dev>
References: <226923@nixpkgs.nixlore.dev> <226923.patch.5c6c35d0f807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226923#discussion_r1414316278
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -1612,6 +1613,14 @@ in
>        '';
>      };
>  
> +    enableAgentMode = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = lib.mdDoc ''

🙄

Ignoring.
