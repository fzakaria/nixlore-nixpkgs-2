From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 06:51:35 +0000
Message-ID: <223749.rc1152808161@nixpkgs.nixlore.dev>
In-Reply-To: <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1152808161
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
> @@ -0,0 +1,140 @@
> +{ lib, config, pkgs, ... }:
> +  let cfg = config.services.wgautomesh;
> +in
> +  with lib;
> +  with builtins;
> +{
> +  options.services.wgautomesh = {
> +    enable = mkEnableOption (mdDoc "Enable the wgautomesh daemon");

```suggestion
    enable = mkEnableOption (mdDoc "the wgautomesh daemon");
```
