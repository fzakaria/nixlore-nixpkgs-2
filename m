From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:56:41 +0000
Message-ID: <224881.rc1257505639@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257505639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.md b/nixos/modules/services/networking/dnsmasq.md
> @@ -0,0 +1,59 @@
> [...]
> +queries and caching, with DNSSEC enabled.
> +
> +This configuration assumes
> +
> +- you have disabled your router's integrated DHCP server, if it has one
> +- your router's address is set in  [](#opt-networking.defaultGateway.address)
> +- your system's Ethernet interface is `eth0`
> +- you have configured the address(es) to forward DNS queries in [](#opt-networking.nameservers)

We should provide an example for those settings
