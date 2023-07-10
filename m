From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 10 Jul 2023 22:59:38 +0000
Message-ID: <224881.rc1258989582@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1257505600@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1257505600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1258989582
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.md b/nixos/modules/services/networking/dnsmasq.md
> @@ -0,0 +1,59 @@
> [...]
> +server by default. This allows you to rely on your own server to perform DNS
> +queries and caching, with DNSSEC enabled.
> +
> +This configuration assumes
> +
> +- you have disabled your router's integrated DHCP server, if it has one
> +- your router's address is set in  [](#opt-networking.defaultGateway.address)
> +- your system's Ethernet interface is `eth0`

Yep, I mean to say it's using eth0 for the purposes of the example. I'll try rephrasing to make that clearer
