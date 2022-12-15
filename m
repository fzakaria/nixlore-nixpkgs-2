From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Thu, 15 Dec 2022 13:05:23 +0000
Message-ID: <203011.rc1049617557@nixpkgs.nixlore.dev>
In-Reply-To: <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1049617557
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -257,282 +15,254 @@ let
> [...]
> +          If using asymmetric routing or other complicated routing, set
> +          this option to loose mode or disable it and setup your own
> +          counter-measures.
> +
> +          This option can be either true (or "strict"), "loose" (only
> +          drop the packet if the source address is not reachable via any
> +          interface) or false.  Defaults to true except the iptables
> +          based firewall is in use and the kernel lacks rpfilter support.

```suggestion
          interface) or false.
```

No need to repeat the default
