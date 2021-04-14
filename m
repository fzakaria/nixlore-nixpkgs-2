From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: init at 3.3.0
Date: Wed, 14 Apr 2021 17:24:08 +0000
Message-ID: <110634.rc613437569@nixpkgs.nixlore.dev>
In-Reply-To: <110634.patch.e6a047b14bff@nixpkgs.nixlore.dev>
References: <110634@nixpkgs.nixlore.dev> <110634.patch.e6a047b14bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110634#discussion_r613437569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -13,6 +13,19 @@ let
>          export NG_CLI_ANALYTICS=false
>        '';
>      };
> +
> +    aws-azure-login = super.aws-azure-login.override {
> +      meta.platforms = pkgs.lib.platforms.linux;

Why is there no libs in inputs? That should be changed in the future.
