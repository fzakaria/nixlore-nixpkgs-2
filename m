From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/looking-glass: init module
Date: Tue, 06 Jul 2021 00:37:29 +0000
Message-ID: <129386.rc664167447@nixpkgs.nixlore.dev>
In-Reply-To: <129386.patch.63c34abfb33b@nixpkgs.nixlore.dev>
References: <129386@nixpkgs.nixlore.dev> <129386.patch.63c34abfb33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129386#discussion_r664167447
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/looking-glass.nix b/nixos/modules/programs/looking-glass.nix
> @@ -0,0 +1,60 @@
> [...]
> +      permissions = mkOption {
> +        type = types.str;
> +        description = "Permission bits for shared memory file";
> +        default = "0660";
> +      };
> +    };
> +
> +    config = mkOption {

```suggestion
    settings = mkOption {
```
When using a freeform module, we use "settings" instead of "config".

See <https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md>
