From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Fri, 30 Jul 2021 15:45:59 +0000
Message-ID: <129468.rc680026875@nixpkgs.nixlore.dev>
In-Reply-To: <129468.rc676133066@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.rc676133066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r680026875
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/litestream/default.nix b/nixos/modules/services/network-filesystems/litestream/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +        ExecStart = "${cfg.package}/bin/litestream replicate";
> +        Restart = "always";
> +        User = "litestream";
> +      };
> +    };
> +
> +    users.users.litestream = {
> +      uid = config.ids.uids.litestream;

fixed
