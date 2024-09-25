From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Wed, 25 Sep 2024 14:59:20 +0000
Message-ID: <154610.rc1775408224@nixpkgs.nixlore.dev>
In-Reply-To: <154610.patch.ae9524ebec59@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev> <154610.patch.ae9524ebec59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#discussion_r1775408224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -57,6 +82,22 @@ in {
> [...]
> +        Highly experimental!!!
> +        Nix-based (RFC 42) configuration for Knot Resolver.
> +
> +        FIXME many issues, e.g.:
> +         - old listen{Plain,TLS,DoH} config gets silently ignored
> +
> +        <link xlink:href="https://example.com/docs/foo"/>
> +        for supported values.

```suggestion
        <https://example.com/docs/foo> for supported values.
```
