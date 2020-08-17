From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 17 Aug 2020 22:46:15 +0000
Message-ID: <89572.rc471815216@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r471815216
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -84,31 +161,82 @@ in
> [...]
> +                  "1.0.0.1@853#cloudflare-dns.com"
> +                ];
> +              }
> +            ];
> +            remote-control.control-enable = true;
> +          };
>          '';
> +        description = "Declarative Unbound configuration";

With the `settings` type allowing arbitrary clauses, it's appropriate to add a man page reference here.
