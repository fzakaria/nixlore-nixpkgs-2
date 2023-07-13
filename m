From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 13 Jul 2023 21:28:53 +0000
Message-ID: <243169.rc1263070069@nixpkgs.nixlore.dev>
In-Reply-To: <243169.patch.fed77d170513@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.patch.fed77d170513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1263070069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
> @@ -92,278 +91,94 @@ in {
> [...]
> -          Settings used by the Kerberos V5 library.
> -        '';
> -      };
> -
> -      realms = mkOption {
> -        type = with types; either attrs lines;
> -        default = {};
>          example = literalExpression ''

This example is probably a bit to big to be properly displayed on search.nixos.org
