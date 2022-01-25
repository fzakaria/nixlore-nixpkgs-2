From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: init
Date: Tue, 25 Jan 2022 21:01:57 +0000
Message-ID: <156763.rc792116567@nixpkgs.nixlore.dev>
In-Reply-To: <156763.patch.6532d3417ea2@nixpkgs.nixlore.dev>
References: <156763@nixpkgs.nixlore.dev> <156763.patch.6532d3417ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156763#discussion_r792116567
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/blocky.nix b/nixos/modules/services/networking/blocky.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  format = pkgs.formats.yaml { };
> +  configFile = format.generate "config.yaml" cfg.settings;
> +in
> +{
> +  options.services.blocky = {
> +    enable = mkEnableOption ''
> +      Fast and lightweight DNS proxy as ad-blocker for local network with many features.

`mkEnableOption` includes a trailing period so you can omit that.
