From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:23:51 +0000
Message-ID: <224881.rc1257501187@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257501187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-adminlte.md b/nixos/modules/services/web-apps/pihole-adminlte.md
> @@ -0,0 +1,22 @@
> [...]
> +AdminLTE requires little configuration, because it is largely is largely parsed
> +from [the Dnsmasq configuration](https://search.nixos.org/options?from=0&size=50&sort=relevance&type=packages&query=services.dnsmasq).
> +
> +Note that most settings on the *Settings* page are Dnsmasq options. Since the
> +configuration is immutable and comes from NixOS options, most settings cannot be
> +changed.
> +
> +Example configuration:

This should contain at least a little bit more or we might as well remove it.
