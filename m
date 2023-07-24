From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Mon, 24 Jul 2023 17:04:30 +0000
Message-ID: <236041.rc1272529087@nixpkgs.nixlore.dev>
In-Reply-To: <236041.patch.af0482207b2e@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.patch.af0482207b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1272529087
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/wayfire.nix b/nixos/modules/programs/wayland/wayfire.nix
> @@ -0,0 +1,50 @@
> +{ config, lib, pkgs, ...}:
> +let
> +  cfg = config.programs.wayfire;
> +in
> +{
> +  meta = {
> +    maintainers = with lib.maintainers; [ rewine ];
> +  };

```suggestion
  meta.maintainers = with lib.maintainers; [ rewine ];
```
