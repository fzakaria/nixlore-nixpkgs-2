From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Mon, 06 Jun 2022 20:54:38 +0000
Message-ID: <167319.rc890559399@nixpkgs.nixlore.dev>
In-Reply-To: <167319.rc890550603@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev> <167319.rc890550603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#discussion_r890559399
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -0,0 +1,192 @@
> [...]
> +        }
> +      '';
> +
> +in
> +{
> +  options = {
> +    services.cgit = mkOption {
> +      type = types.listOf (types.submodule ({ config, ... }: {

This way currently gives the ability to run multiple cgit instances on the same vhost.
