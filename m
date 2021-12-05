From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Sun, 05 Dec 2021 21:18:14 +0000
Message-ID: <148637.rc762616759@nixpkgs.nixlore.dev>
In-Reply-To: <148637.patch.5ce70619451a@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev> <148637.patch.5ce70619451a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#discussion_r762616759
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -996,6 +997,64 @@ in
> [...]
> +            local = "10.0.0.22";
> +            dev = "enp4s0f0";
> +            type = "tap";
> +          };
> +        }
> +      '';
> +      description = ''
> +        This option allows you to define a Generic Routing Encapsulation (GRE) tunnel.

```suggestion
        This option allows you to define Generic Routing Encapsulation (GRE) tunnels.
```
