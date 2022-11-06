From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Sun, 06 Nov 2022 03:00:20 +0000
Message-ID: <199150.rc1014761283@nixpkgs.nixlore.dev>
In-Reply-To: <199150.patch.4a73fad51552@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev> <199150.patch.4a73fad51552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#discussion_r1014761283
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -304,9 +304,63 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
> [...]
> +      [](#opt-services.grafana.provision.datasources.path) (or
> +      [](#opt-services.grafana.provision.dashboards.path). This is useful when having
> +      provisioning files from non-NixOS Grafana instances that you also want to
> +      deploy to NixOS.
> +
> +    - [](#opt-services.grafana.provision.notifiers) is not affected by this change because
> +      this feature will is deprecated by Grafana and will probably removed in Grafana 10.
> +      It's recommended to use `services.grafana.provision.alerting.contactPoints` instead.

```suggestion
    - [](#opt-services.grafana.provision.notifiers) is not affected by this change because
      this feature is deprecated by Grafana and will probably removed in Grafana 10.
      It's recommended to use `services.grafana.provision.alerting.contactPoints` instead.
```
