From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Tue, 14 Dec 2021 02:57:29 +0000
Message-ID: <114419.rc768279466@nixpkgs.nixlore.dev>
In-Reply-To: <114419.rc768126153@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.rc768126153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r768279466
X-GitHub-Login: Pacman99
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

yup
