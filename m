From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Thu, 13 Jul 2023 19:30:06 +0000
Message-ID: <242467.rc1262976899@nixpkgs.nixlore.dev>
In-Reply-To: <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1262976899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/soft-serve.nix b/nixos/modules/services/misc/soft-serve.nix
> @@ -0,0 +1,213 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.soft-serve;
> +  configFile = format.generate "config.yaml" cfg.settings;
> +  exe = getExe cfg.package;
> +  format = pkgs.formats.yaml { };
> +  user = "soft-serve";

```suggestion
```
