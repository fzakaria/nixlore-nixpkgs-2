From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pihole exporter
Date: Sun, 23 May 2021 14:19:28 +0000
Message-ID: <123304.rc637553970@nixpkgs.nixlore.dev>
In-Reply-To: <123304.patch.07245189195c@nixpkgs.nixlore.dev>
References: <123304@nixpkgs.nixlore.dev> <123304.patch.07245189195c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123304#discussion_r637553970
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
> @@ -0,0 +1,74 @@
> [...]
> +      '';
> +    };
> +    piholePort = mkOption {
> +      type = types.port;
> +      default = "80";
> +      example = "443";
> +      description = ''
> +        The port pihole webinterface is reachabil

```suggestion
        The port pihole webinterface is reachable on
```

?
