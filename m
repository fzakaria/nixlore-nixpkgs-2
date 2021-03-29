From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fprintd: add TOD support
Date: Mon, 29 Mar 2021 10:49:41 +0000
Message-ID: <117928.rc603194406@nixpkgs.nixlore.dev>
In-Reply-To: <117928.patch.b29ed560497a@nixpkgs.nixlore.dev>
References: <117928@nixpkgs.nixlore.dev> <117928.patch.b29ed560497a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117928#discussion_r603194406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -27,13 +28,42 @@ in
> [...]
> +        driver =  {
> +
> +          package = mkOption {
> +            type = types.package;
> +            default = pkgs.libfprint-2-tod1-goodix;
> +            defaultText = "pkgs.libfprint-2-tod1-goodix";
> +            description = ''
> +              TOD package to use.

```suggestion
              Touch OEM Drivers (TOD) package to use.
```
