From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tempo: 1.1.0 -> 1.4.1, add NixOS module
Date: Fri, 08 Jul 2022 18:33:45 +0000
Message-ID: <178254.rc917055041@nixpkgs.nixlore.dev>
In-Reply-To: <178254.rc912271947@nixpkgs.nixlore.dev>
References: <178254@nixpkgs.nixlore.dev> <178254.rc912271947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178254#discussion_r917055041
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/tracing/tempo.nix b/nixos/modules/services/tracing/tempo.nix
> @@ -0,0 +1,66 @@
> [...]
> +  options.services.tempo = {
> +    enable = mkEnableOption "Grafana Tempo";
> +
> +    settings = mkOption {
> +      type = settingsFormat.type;
> +      default = {};
> +      description = ''
> +        Specify the configuration for Tempo in Nix.

Yeah, added.
