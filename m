From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:23:25 +0000
Message-ID: <224881.rc1257501137@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257501137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-adminlte.md b/nixos/modules/services/web-apps/pihole-adminlte.md
> @@ -0,0 +1,22 @@
> [...]
> +
> +The Pi-hole suite provides a web GUI for controlling and monitoring
> +[pihole-FTL](#module-services-networking-pihole-ftl).
> +
> +## Configuration {#module-services-web-apps-pihole-adminlte-configuration}
> +
> +AdminLTE requires little configuration, because it is largely is largely parsed
> +from [the Dnsmasq configuration](https://search.nixos.org/options?from=0&size=50&sort=relevance&type=packages&query=services.dnsmasq).

This should point to the modules itself similar to the pihole-ftl link above
