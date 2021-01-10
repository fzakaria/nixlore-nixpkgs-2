From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/prometheus: add gce_sd_configs scrapeConfig option
Date: Sun, 10 Jan 2021 14:49:44 +0000
Message-ID: <107895.rc554578048@nixpkgs.nixlore.dev>
In-Reply-To: <107895.patch.cbe4de90affd@nixpkgs.nixlore.dev>
References: <107895@nixpkgs.nixlore.dev> <107895.patch.cbe4de90affd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107895#discussion_r554578048
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -555,6 +563,48 @@ let
> [...]
> +        />.
> +      '';
> +
> +      refresh_interval = mkDefOpt types.str "60s" ''
> +        Refresh interval to re-read the instance list.
> +      '';
> +
> +      port = mkDefOpt types.int "80" ''

```suggestion
      port = mkDefOpt types.port "80" ''
```
