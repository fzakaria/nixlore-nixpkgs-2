From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 13 Sep 2023 03:51:57 +0000
Message-ID: <224881.rc1323907344@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1323907344
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.md b/nixos/modules/services/networking/dnsmasq.md
> @@ -0,0 +1,59 @@
> [...]
> +### A authoritative DHCP and DNS server on a home network {#module-services-networking-dnsmasq-configuration-home}
> +
> +On a home network, you can use Dnsmasq as a DHCP and DNS server. New devices on
> +your network will be configured by Dnsmasq, and instructed to use it as the DNS
> +server by default. This allows you to rely on your own server to perform DNS
> +queries and caching, with DNSSEC enabled.
> +
> +This configuration assumes

```suggestion
The following example assumes that
```
I think this is a little more obvious.
