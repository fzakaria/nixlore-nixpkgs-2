From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mepo: 0.4.2 -> 1.1, init module
Date: Wed, 26 Oct 2022 20:55:28 +0000
Message-ID: <197275.rc1006178995@nixpkgs.nixlore.dev>
In-Reply-To: <197275.patch.5f07247a0738@nixpkgs.nixlore.dev>
References: <197275@nixpkgs.nixlore.dev> <197275.patch.5f07247a0738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197275#discussion_r1006178995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mepo.nix b/nixos/modules/programs/mepo.nix
> @@ -0,0 +1,60 @@
> [...]
> +    enable = mkEnableOption (mdDoc "Fast, simple, hackable OSM map viewer");
> +
> +    locationBackends = {
> +      gpsd = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = mdDoc "Whether to enable location detection via gpsd.
> +          This may require additional configuration of gpsd, see [here](#opt-services.gpsd.enable)";

```suggestion
        description = mdDoc ''
          Whether to enable location detection via gpsd.
          This may require additional configuration of gpsd, see [here](#opt-services.gpsd.enable)
        '';
```
