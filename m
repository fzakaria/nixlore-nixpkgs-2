From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Wed, 25 May 2022 20:21:34 +0000
Message-ID: <153665.rc882083385@nixpkgs.nixlore.dev>
In-Reply-To: <153665.patch.ea93ecb476d6@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.patch.ea93ecb476d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r882083385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -4,6 +4,7 @@ with lib;
>  
>  let
>    prl-tools = config.hardware.parallels.package;
> +  aarch64 = pkgs.stdenv.hostPlatform.system == "aarch64-linux";

```suggestion
  isAarch64Linux = pkgs.stdenv.hostPlatform.system == "aarch64-linux";
```
