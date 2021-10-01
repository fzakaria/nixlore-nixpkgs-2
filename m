From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support virtual Nintendo Switch Pro controllers in joycond
Date: Fri, 01 Oct 2021 14:03:55 +0000
Message-ID: <139502.rc720276140@nixpkgs.nixlore.dev>
In-Reply-To: <139502.patch.1af6417b8693@nixpkgs.nixlore.dev>
References: <139502@nixpkgs.nixlore.dev> <139502.patch.1af6417b8693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139502#discussion_r720276140
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/joycond.nix b/nixos/modules/services/hardware/joycond.nix
> @@ -0,0 +1,40 @@
> [...]
> +    enable = mkEnableOption "support for Nintendo Pro Controllers and Joycons";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.joycond;
> +      defaultText = "pkgs.joycond";
> +      description = ''
> +        joycond derivation to use.

```suggestion
        The joycond package to use.
```
