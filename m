From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: rename from services.mingetty
Date: Tue, 05 Jan 2021 08:39:07 +0000
Message-ID: <108465.rc551787480@nixpkgs.nixlore.dev>
In-Reply-To: <108465.patch.6c3d21aff953@nixpkgs.nixlore.dev>
References: <108465@nixpkgs.nixlore.dev> <108465.patch.6c3d21aff953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108465#discussion_r551787480
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -4,7 +4,7 @@ with lib;
>  
>  let
>  
> -  autologinArg = optionalString (config.services.mingetty.autologinUser != null) "--autologin ${config.services.mingetty.autologinUser}";
> +  autologinArg = optionalString (config.services.getty.autologinUser != null) "--autologin ${config.services.mingetty.autologinUser}";

```suggestion
  autologinArg = optionalString (config.services.getty.autologinUser != null) "--autologin ${config.services.getty.autologinUser}";
```
