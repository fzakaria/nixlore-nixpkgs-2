From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Mon, 12 Apr 2021 14:58:08 +0000
Message-ID: <119172.rc611705930@nixpkgs.nixlore.dev>
In-Reply-To: <119172.rc611244664@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.rc611244664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r611705930
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/trafficserver.nix b/nixos/modules/services/web-servers/trafficserver.nix
> @@ -0,0 +1,317 @@
> [...]
> +
> +        Consult the <link xlink:href="${getManualUrl "ip_allow.yaml"}">upstream
> +        documentation</link> for more details.
> +      '';
> +    };
> +
> +    logging = mkOption {
> +      type = yaml.type;

Fixed.
