From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-lnd-exporter: init
Date: Thu, 11 Jun 2020 12:53:15 +0000
Message-ID: <89449.rc438759178@nixpkgs.nixlore.dev>
In-Reply-To: <89449.patch.876bf3abc932@nixpkgs.nixlore.dev>
References: <89449@nixpkgs.nixlore.dev> <89449.patch.876bf3abc932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89449#discussion_r438759178
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -202,6 +202,46 @@ let
>        '';
>      };
>  
> +    lnd = {
> +      exporterConfig = {
> +        enable = true;
> +        user = "root";

```suggestion
```
