From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Mon, 13 Dec 2021 21:13:14 +0000
Message-ID: <114419.rc768126153@nixpkgs.nixlore.dev>
In-Reply-To: <114419.patch.b5176b5d4bf4@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.patch.b5176b5d4bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r768126153
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservices/default.nix b/nixos/modules/services/misc/matrix-appservices/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +    services.matrix-appservices = {
> +      services = mkOption {
> +        type = types.attrsOf asOpts;
> +        default = { };
> +        example = literalExpression ''
> +          whatsapp = {
> +            format = "mautrix";
> +            package = pkgs.whatsapp;

This should probably be `pkgs.mautrix-whatsapp`.
