From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: init
Date: Tue, 18 Jul 2023 12:07:31 +0000
Message-ID: <243550.rc1266675316@nixpkgs.nixlore.dev>
In-Reply-To: <243550.patch.18010665ca0c@nixpkgs.nixlore.dev>
References: <243550@nixpkgs.nixlore.dev> <243550.patch.18010665ca0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243550#discussion_r1266675316
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -0,0 +1,97 @@
> [...]
> +      '';
> +    };
> +
> +    createDatabase = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = lib.mdDoc ''
> +        Wether to enable and configure `services.postgres` to ensure that the database user `matrix-sliding-sync`

typo
```suggestion
        Whether to enable and configure `services.postgres` to ensure that the database user `matrix-sliding-sync`
```
