From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sun, 23 Jul 2023 14:19:27 +0000
Message-ID: <244907.rc1271456064@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.c334748b1378@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.c334748b1378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271456064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/defaults.nix b/nixos/modules/system/boot/loader/defaults.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    timeout = mkOption {
> +      default = 5;
> +      type = types.nullOr types.int;
> +      description = lib.mdDoc ''
> +        Timeout (in seconds) until loader boots the default menu item. Use null if the loader menu should be displayed indefinitely.
> +
> +        Not all bootloaders supports timeouts.

```suggestion
        :::NOTE
        Not all bootloaders supports timeouts.
        :::
```
Was that the syntax? Can't remember and searching on mobile is not fun.
