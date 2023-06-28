From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 28 Jun 2023 17:26:21 +0000
Message-ID: <231951.rc1245544713@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1245544713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -238,10 +262,46 @@ in {
> [...]
> +      default = {};
> +      type = types.submodule ({ config, ... }: {
> +        options = {
> +          enable = mkEnableOption "the Lanzaboote's SecureBoot implementation";
> +
> +          pkiBundle = mkOption {
> +            type = types.nullOr types.path;
> +            description = "PKI bundle containing db, PK, KEK";

```suggestion
            description = "PKI bundle containing db, PK and KEK files";
```
