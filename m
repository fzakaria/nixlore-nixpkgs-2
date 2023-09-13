From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 13 Sep 2023 03:52:58 +0000
Message-ID: <224881.rc1323907834@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1323907834
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.md b/nixos/modules/services/networking/dnsmasq.md
> @@ -0,0 +1,59 @@
> [...]
> +This configuration assumes
> +
> +- you have disabled your router's integrated DHCP server, if it has one
> +- your router's address is set in  [](#opt-networking.defaultGateway.address)
> +- your system's Ethernet interface is `eth0`
> +- you have configured the address(es) to forward DNS queries in [](#opt-networking.nameservers)
> +
> +```

```suggestion
```nix
```
