From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Thu, 20 May 2021 23:36:53 +0000
Message-ID: <119132.rc636541574@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc624503862@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc624503862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r636541574
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +      ];
> +      extraPlugins = with postgresql.pkgs; [ postgis ];
> +    };
> +
> +    users.users.${user} = {
> +      description = "Mobilizon daemon user";
> +      group = group;
> +      isSystemUser = true;

Awesome. So as long as the COOKIE is the same, a user will be able to connect with a remote shell. great! Thanks for testing.
