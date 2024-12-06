From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scanservjs: init at 2.27.1; nixos/scanservjs: init
Date: Fri, 06 Dec 2024 08:08:30 +0000
Message-ID: <249806.rc1872779423@nixpkgs.nixlore.dev>
In-Reply-To: <249806.patch.ce37a0a30a45@nixpkgs.nixlore.dev>
References: <249806@nixpkgs.nixlore.dev> <249806.patch.ce37a0a30a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249806#discussion_r1872779423
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/scanservjs.nix b/nixos/modules/services/hardware/scanservjs.nix
> @@ -0,0 +1,155 @@
> [...]
> +      description = ''
> +        Config to set in config.local.js's `afterConfig`
> +      '';
> +      type = lib.types.submodule {
> +        freeformType = settingsFormat.type;
> +        options.host = lib.mkOption {
> +          type = lib.types.str;
> +          description = "The IP to listen on";

```suggestion
          description = "The IP to listen on.";
```
