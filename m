From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Wed, 23 Feb 2022 15:44:20 +0000
Message-ID: <161521.rc813032550@nixpkgs.nixlore.dev>
In-Reply-To: <161521.patch.ae2f179c9b27@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev> <161521.patch.ae2f179c9b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#discussion_r813032550
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgadmin4-standalone.nix b/nixos/tests/pgadmin4-standalone.nix
> @@ -0,0 +1,43 @@
> [...]
> +          }
> +        ];
> +      };
> +
> +      services.pgadmin4 = {
> +        enable = true;
> +        initialEmail = "bruh@localhost.de";
> +        initialPassword = "bruh2012!";

this will only work in desktop mode (which isn't used by default, and kind of obsolete in multiUser environments..)
