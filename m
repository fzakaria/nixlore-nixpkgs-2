From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Tue, 02 Jan 2024 22:23:40 +0000
Message-ID: <224881.rc1439914205@nixpkgs.nixlore.dev>
In-Reply-To: <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1439914205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.md b/nixos/modules/services/networking/pihole-ftl.md
> @@ -0,0 +1,53 @@
> [...]
> +*Upstream documentation*: <https://docs.pi-hole.net/ftldns/>
> +
> +pihole-FTL is a fork of [Dnsmasq](#module-services-networking-dnsmasq),
> +providing some additional features, including an API for analysis and
> +statistics.
> +
> +This module uses the configuration [options of the Dnsmasq
> +module](#module-services-networking-dnsmasq).

```suggestion
This module uses the configuration {#module-services-networking-dnsmasq}.
```
also we don't need to write so shotr lines, that a simple sentence no longer fits onto it.
