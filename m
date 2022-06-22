From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 22 Jun 2022 11:22:53 +0000
Message-ID: <162484.rc903615798@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r903615798
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,166 @@
> +{ config, pkgs, lib, ... }:
> +let
> +  cfg = config.services.keter;
> +in
> +{
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ jappie ];
> +  };

```suggestion
  meta = {
    maintainers = with lib.maintainers; [ jappie ];
  };
```
