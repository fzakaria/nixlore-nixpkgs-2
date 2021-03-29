From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fprintd: add TOD support
Date: Mon, 29 Mar 2021 10:49:39 +0000
Message-ID: <117928.rc603194394@nixpkgs.nixlore.dev>
In-Reply-To: <117928.patch.b29ed560497a@nixpkgs.nixlore.dev>
References: <117928@nixpkgs.nixlore.dev> <117928.patch.b29ed560497a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117928#discussion_r603194394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -27,13 +28,42 @@ in
> [...]
> +              TOD package to use.
> +            '';
> +          };
> +
> +          path = mkOption {
> +            type = types.nullOr types.path;
> +            description = ''
> +              The path to TOD directory containing the driver

```suggestion
              The path to Touch OEM Drivers (TOD) directory containing the driver
```
