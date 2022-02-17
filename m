From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Thu, 17 Feb 2022 01:55:35 +0000
Message-ID: <158605.rc808603584@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc806138085@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc806138085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r808603584
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -176,548 +169,497 @@ in {
> [...]
> +                    description = ''
> +                      List of HTTP resources to serve on this listener.
>                      '';
>                    };
>                  };
>                });
> +              default = [ {
> +                port = 8448;

Migrated to a default setup for reverse proxying via localhost.
