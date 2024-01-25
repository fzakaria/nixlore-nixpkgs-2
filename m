From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: Allow running multiple netbird networks in parallel
Date: Thu, 25 Jan 2024 16:10:00 +0000
Message-ID: <246055.rc1466601817@nixpkgs.nixlore.dev>
In-Reply-To: <246055.patch.c2d822e6b02a@nixpkgs.nixlore.dev>
References: <246055@nixpkgs.nixlore.dev> <246055.patch.c2d822e6b02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246055#discussion_r1466601817
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
> @@ -0,0 +1,56 @@
> [...]
> +```nix
> +services.netbird.tunnels.wt0.stateDir = "netbird";
> +```
> +
> +The `enable` option is mainly kept for backward compatibility, as defining netbird
> +tunnels through the `tunnels` option is more expressive.
> +
> +## Multiple connexions setup {#module-services-netbird-multiple-connexions}

```suggestion
## Multiple connections setup {#module-services-netbird-multiple-connections}
```

french spotted
