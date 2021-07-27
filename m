From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Tue, 27 Jul 2021 07:45:22 +0000
Message-ID: <116578.rc677202059@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc610020826@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc610020826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r677202059
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,79 @@
> [...]
> +    package = mkOption {
> +      default = pkgs.nodePackages.node-red;
> +      defaultText = "pkgs.nodePackages.node-red";
> +      type = types.package;
> +      description = "Node-RED package to use.";
> +    };
> +
> +    configFile = mkOption {

This is something that should be added by someone willing to submit the patch, since I don't feel strongly about how the config file is generated/parsed, the end result is more or less the same and it's a matter of improvement to be made to this basic module I'm providing. I think we should get it into Nix first so that it can be used, before worrying about how the configuration file is generated, although I think it's important that we provide these options sooner rather than later, I personally wouldn't have a need for it.
