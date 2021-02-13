From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/picom: Add package option
Date: Sat, 13 Feb 2021 18:08:07 +0000
Message-ID: <113011.rc575695863@nixpkgs.nixlore.dev>
In-Reply-To: <113011.patch.ecaa3c5c526e@nixpkgs.nixlore.dev>
References: <113011@nixpkgs.nixlore.dev> <113011.patch.ecaa3c5c526e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113011#discussion_r575695863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -61,6 +61,14 @@ in {
>        '';
>      };
>  
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.picom;
> +      description = ''
> +        The Picom derivation to use.

```suggestion
        The Picom package to use.
```
