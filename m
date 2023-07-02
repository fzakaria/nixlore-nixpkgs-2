From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 01:31:09 +0000
Message-ID: <240982.rc1249071646@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249045296@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249045296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249071646
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +      '';
> +    };
> +
> +    networking.jool.nat64.enable = lib.mkEnableOption (lib.mdDoc "a NAT64 instance of Jool.");
> +    networking.jool.nat64.config = lib.mkOption {
> +      type = configFormat.type;
> +      default = defaultNat64;
> +      example = lib.literalExpression ''

If it can handle [this](https://search.nixos.org/options?channel=23.05&show=services.grafana-agent.settings&from=0&size=50&sort=relevance&type=packages&query=services.grafana-agent.settings) it's probably fine.
