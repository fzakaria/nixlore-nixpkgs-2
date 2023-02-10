From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appservice-discord: customizable `package`
Date: Fri, 10 Feb 2023 17:05:52 +0000
Message-ID: <215696.rc1103013056@nixpkgs.nixlore.dev>
In-Reply-To: <215696.rc1102999427@nixpkgs.nixlore.dev>
References: <215696@nixpkgs.nixlore.dev> <215696.rc1102999427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215696#discussion_r1103013056
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/appservice-discord.nix b/nixos/modules/services/matrix/appservice-discord.nix
> @@ -16,6 +15,14 @@ in {
>      services.matrix-appservice-discord = {
>        enable = mkEnableOption (lib.mdDoc "a bridge between Matrix and Discord");
>  
> +      package = mkOption {
> +        type = types.package;
> +        example = literalExpression "config.package";

I've removed the example.
