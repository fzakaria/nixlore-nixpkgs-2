From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-bitcoin-exporter: init
Date: Wed, 10 Jun 2020 21:40:26 +0000
Message-ID: <89267.rc438423775@nixpkgs.nixlore.dev>
In-Reply-To: <89267.rc438377847@nixpkgs.nixlore.dev>
References: <89267@nixpkgs.nixlore.dev> <89267.rc438377847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89267#discussion_r438423775
X-GitHub-Login: mmilata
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

I wanted to test if changing it works. Since no other test does this I've removed it.
