From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 15:00:14 +0000
Message-ID: <246253.rc1279437316@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1279437316
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dcgm.nix b/nixos/modules/services/monitoring/dcgm.nix
> @@ -0,0 +1,208 @@
> [...]
> +      type = types.str;
> +      default = "127.0.0.1";
> +      description = lib.mdDoc ''
> +        Specify the IP address of the network interface that the host engine should listen on.
> +
> +        ALL = bind to all interfaces.
> +
> +        NOTE: This must be an IP address. Do not use a hostname.

There's a special syntax for notes that will be picked up by the documentation

```
::: {.note}
  This is a note
:::
```

See more here: https://nixos.org/manual/nixpkgs/stable/#sec-contributing-markup
