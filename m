From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-apcupsd-exporter: new module
Date: Wed, 10 Jun 2020 21:29:27 +0000
Message-ID: <90077.rc438418867@nixpkgs.nixlore.dev>
In-Reply-To: <90077.rc438411019@nixpkgs.nixlore.dev>
References: <90077@nixpkgs.nixlore.dev> <90077.rc438411019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90077#discussion_r438418867
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/apcupsd.nix b/nixos/modules/services/monitoring/prometheus/exporters/apcupsd.nix
> @@ -0,0 +1,38 @@
> [...]
> +      default = ":3551";
> +      description = ''
> +        Address of the apcupsd Network Information Server (NIS).
> +      '';
> +    };
> +
> +    apcupsdNetwork = mkOption {
> +      type = types.str;

TIL thanks, will update!
