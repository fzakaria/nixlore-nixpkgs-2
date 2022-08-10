From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: refactor, nixos/writefreely: init
Date: Wed, 10 Aug 2022 01:28:51 +0000
Message-ID: <185738.rc941929223@nixpkgs.nixlore.dev>
In-Reply-To: <185738.patch.dd5bc77a32be@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev> <185738.patch.dd5bc77a32be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738#discussion_r941929223
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
> @@ -0,0 +1,102 @@
> [...]
> +      type = lib.types.submodule {
> +        freeformType = settingsFormat.type;
> +      };
> +      default = {};
> +      description = ''
> +        Configuration for WriteFreely
> +        https://writefreely.org/docs/latest/admin/config
> +      '';

```suggestion
      description = ''
        Configuration for WriteFreely. See the
        [upstream documentation](https://writefreely.org/docs/latest/admin/config)
        for available options.
      '';
```
