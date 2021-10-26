From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Tue, 26 Oct 2021 19:25:07 +0000
Message-ID: <142758.rc736851865@nixpkgs.nixlore.dev>
In-Reply-To: <142758.patch.4d69ad4b1f41@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.patch.4d69ad4b1f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r736851865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,193 @@
> [...]
> +    options.services.heisenbridge = {
> +        enable = mkEnableOption "the Matrix<->IRC bridge";
> +
> +        package = mkOption {
> +          type = types.package;
> +          default = pkgs.heisenbridge;
> +          defaultText = "pkgs.heisenbridge";
> +          example = "pkgs.heisenbridge.override {}";

```suggestion
          example = "pkgs.heisenbridge.override { ... = ...;}";
```
