From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Sun, 23 Jan 2022 16:47:20 +0000
Message-ID: <156096.rc790301959@nixpkgs.nixlore.dev>
In-Reply-To: <156096.patch.3869ce784e80@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev> <156096.patch.3869ce784e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#discussion_r790301959
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -59,6 +61,21 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> +  the `WireGuard` section within each of your netdev definitions.
> +  For example like this:
> +  ```nix
> +  {
> +    systemd.network.netdev.my-wireguard-interface = {
> +      wireguardConfig.RouteTable = "off";
> +    };
> +  }

This defaults flip been reverted in v250.3 (which this PR doesn't include yet).

@jonringer We should bump and revert this release note section.
