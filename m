From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/looking-glass: init module
Date: Mon, 12 Jul 2021 01:36:29 +0000
Message-ID: <129386.rc667572796@nixpkgs.nixlore.dev>
In-Reply-To: <129386.patch.63c34abfb33b@nixpkgs.nixlore.dev>
References: <129386@nixpkgs.nixlore.dev> <129386.patch.63c34abfb33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129386#discussion_r667572796
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/looking-glass.nix b/nixos/modules/programs/looking-glass.nix
> @@ -0,0 +1,60 @@
> [...]
> +  cfg = config.looking-glass;
> +in {
> +  options.looking-glass = {
> +    enable = mkEnableOption "Module for installing and configuring <package>looking-glass-client</package>.";
> +    package = mkOption {
> +      type = types.package;
> +      description = "The looking-glass-client package to install";
> +      default = pkgs.looking-glass-client;

```suggestion
      default = pkgs.looking-glass-client;
      defaultText = "pkgs.looking-glass-client";
```
