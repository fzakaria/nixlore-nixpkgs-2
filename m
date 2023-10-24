From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 24 Oct 2023 09:41:31 +0000
Message-ID: <231951.rc1369889540@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1369889540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -236,10 +265,42 @@ in {
>        '';
>      };
>  
> +    secureBoot = mkOption {
> +      default = {};
> +      type = types.submodule ({ config, ... }: {
> +        options = {
> +          enable = mkEnableOption "the Lanzaboote's SecureBoot implementation";

This would complete to ``Whether to enable the Lanzaboote's SecureBoot implementation.`` I am not a native speaker but that sounds odd.

```suggestion
          enable = mkEnableOption "Lanzaboote's SecureBoot implementation";
```
