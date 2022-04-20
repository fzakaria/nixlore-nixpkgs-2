From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Wed, 20 Apr 2022 08:28:47 +0000
Message-ID: <168510.rc853868623@nixpkgs.nixlore.dev>
In-Reply-To: <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev> <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#discussion_r853868623
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -8,7 +8,7 @@ let
>  in {
>    options = {
>      services.create_ap = {
> -      enable = mkEnableOption "Open wifi hotspots using create_ap";
> +      enable = mkEnableOption "Setup wifi hotspots using create_ap";

`mkEnableOption` will prepend the phrase "Whether to enable ", so it should actually be lowercase

https://github.com/NixOS/nixpkgs/blob/372d0a707e13e20443543461ff4f7c00454dea8c/lib/options.nix#L97


```suggestion
      enable = mkEnableOption "setup wifi hotspots using create_ap";
```
