From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-bitcoin-exporter: init
Date: Wed, 10 Jun 2020 20:05:15 +0000
Message-ID: <89267.rc438377847@nixpkgs.nixlore.dev>
In-Reply-To: <89267.patch.6b028bcf358f@nixpkgs.nixlore.dev>
References: <89267@nixpkgs.nixlore.dev> <89267.patch.6b028bcf358f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89267#discussion_r438377847
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -78,6 +78,24 @@ let
>        '';
>      };
>  
> +    bitcoin = {
> +      exporterConfig = {
> +        enable = true;
> +        port = 9934;

Why the alternate port?
