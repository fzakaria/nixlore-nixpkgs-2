From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Wed, 11 Nov 2020 23:13:59 +0000
Message-ID: <101852.rc521693654@nixpkgs.nixlore.dev>
In-Reply-To: <101852.patch.875e1f08538a@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.patch.875e1f08538a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r521693654
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/wmderland.nix b/nixos/modules/services/x11/window-managers/wmderland.nix
> @@ -0,0 +1,61 @@
> [...]
> +  options.services.xserver.windowManager.wmderland = {
> +    enable = mkEnableOption "wmderland";
> +
> +    extraSessionCommands = mkOption {
> +      default = "";
> +      type = types.lines;
> +      description = ''
> +        Sehll commands executed just before wmderland is started.

```suggestion
        Shell commands executed just before wmderland is started.
```
