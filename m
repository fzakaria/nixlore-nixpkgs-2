From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Mon, 02 Oct 2023 22:29:20 +0000
Message-ID: <254405.rc1343223953@nixpkgs.nixlore.dev>
In-Reply-To: <254405.r1653608297@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.r1653608297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1343223953
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -332,6 +332,16 @@ in
>                  always allowed to connect.
>                '';
>              };
> +
> +            flake-registry = mkOption {
> +              type = types.str;

don't you mean `nullOr str`?
