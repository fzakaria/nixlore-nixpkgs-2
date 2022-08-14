From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Sun, 14 Aug 2022 05:44:35 +0000
Message-ID: <186536.rc945232318@nixpkgs.nixlore.dev>
In-Reply-To: <186536.patch.9c52987b51dc@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev> <186536.patch.9c52987b51dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#discussion_r945232318
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/spice-webdavd.nix b/nixos/modules/services/misc/spice-webdavd.nix
> @@ -0,0 +1,34 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.spice-webdavd;
> +in
> +{
> +  options = {
> +    services.spice-webdavd = {
> +      enable = mkEnableOption "Spice guest webdav proxy daemon";

[src](https://github.com/nixos/nixpkgs/blob/d8e52b5b53cf58babb1f48c9e7e28ab0a198a219/lib/options.nix#L98)
```suggestion
      enable = mkEnableOption "the spice guest webdav proxy daemon";
```
