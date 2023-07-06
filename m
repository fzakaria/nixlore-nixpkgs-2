From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Thu, 06 Jul 2023 21:37:52 +0000
Message-ID: <241973.rc1254945574@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1254945574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -136,7 +136,108 @@ in {
> [...]
> +                  "client"
> +                ];
> +              };
> +              compress = mkOption {
> +                default = false;
> +                type = types.bool;
> +                description = lib.mdDoc ''
> +                  Should synapse compress HTTP responses to clients that support it?

```suggestion
                  Wether synapse should compress HTTP responses to clients that support it.
```
