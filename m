From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Sat, 08 Jul 2023 19:00:07 +0000
Message-ID: <221318.rc1257336811@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1257316502@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1257316502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1257336811
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -151,13 +170,40 @@ in {
>  
>        package = mkOption {
>          type = types.package;
> -        default = pkgs.matrix-synapse;
> -        defaultText = literalExpression "pkgs.matrix-synapse";
> +        default = pkgs.matrix-synapse-unwrapped;
> +        defaultText = literalExpression "pkgs.matrix-synapse-unwrapped";

Applied in 17dcdfe3d266e76a4b04bd7a42f2feb1d2d44794
