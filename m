From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-mpd-exporter: init at 0.1.0
Date: Thu, 11 Mar 2021 17:54:27 +0000
Message-ID: <108342.rc592576941@nixpkgs.nixlore.dev>
In-Reply-To: <108342.patch.7b2fe9de05f4@nixpkgs.nixlore.dev>
References: <108342@nixpkgs.nixlore.dev> <108342.patch.7b2fe9de05f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108342#discussion_r592576941
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mpd.nix b/nixos/modules/services/monitoring/prometheus/exporters/mpd.nix
> @@ -0,0 +1,51 @@
> [...]
> +  extraOpts = {
> +    port = mkOption {
> +      type = types.port;
> +      default = "9806";
> +      description = ''
> +        Port to bind to
> +      '';
> +    };

```suggestion
```
`port` is a default option, it is already defined in `exporters.nix`
