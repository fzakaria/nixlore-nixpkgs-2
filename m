From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Mon, 01 Aug 2022 18:43:51 +0000
Message-ID: <184586.rc934814744@nixpkgs.nixlore.dev>
In-Reply-To: <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r934814744
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,370 @@
> [...]
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      default = {};
> +      description = mdDoc ''
> +        The primary sftpgo configuration. See the
> +        [configuration reference](https://github.com/drakkan/sftpgo/blob/main/docs/full-configuration.md")

```suggestion
        [configuration reference](https://github.com/drakkan/sftpgo/blob/main/docs/full-configuration.md)
```
