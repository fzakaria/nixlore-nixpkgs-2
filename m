From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Sun, 02 Oct 2022 08:31:37 +0000
Message-ID: <193757.rc985201376@nixpkgs.nixlore.dev>
In-Reply-To: <193757.patch.c1078e1720db@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev> <193757.patch.c1078e1720db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#discussion_r985201376
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -49,7 +49,7 @@ with lib;
>        };
>        services.openssh = {
>          enable = mkDefault true;
> -        passwordAuthentication = mkDefault false;
> +        settings.passwordAuthentication = mkDefault false;

```suggestion
        settings.PasswordAuthentication = mkDefault false;
```
