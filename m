From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Tue, 09 Aug 2022 07:13:07 +0000
Message-ID: <185231.rc940980383@nixpkgs.nixlore.dev>
In-Reply-To: <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r940980383
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -33,15 +33,38 @@ in
> [...]
> -      description = lib.mdDoc "The k3s server to connect to. This option only makes sense for an agent.";
> +      description = lib.mdDoc ''
> +        The k3s server to connect to.
> +
> +        Servers and agents need to communicate each other.
> +        Read [the networking docs][1] to know how to configure the firewall.
> +
> +        [1]: https://rancher.com/docs/k3s/latest/en/installation/installation-requirements/#networking

```suggestion
        Read [the networking docs](https://rancher.com/docs/k3s/latest/en/installation/installation-requirements/#networking) to know how to configure the firewall.
```
