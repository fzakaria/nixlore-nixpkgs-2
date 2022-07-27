From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services: invariant option docs MD conversions
Date: Wed, 27 Jul 2022 21:24:15 +0000
Message-ID: <183105.rc931594166@nixpkgs.nixlore.dev>
In-Reply-To: <183105.patch.15d27aaae4ce@nixpkgs.nixlore.dev>
References: <183105@nixpkgs.nixlore.dev> <183105.patch.15d27aaae4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183105#discussion_r931594166
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/pantalaimon-options.nix b/nixos/modules/services/matrix/pantalaimon-options.nix
> @@ -60,9 +60,9 @@ with lib;
>      extraSettings = mkOption {
>        type = types.attrs;
>        default = { };
> -      description = ''
> +      description = lib.mdDoc ''
>          Extra configuration options. See
> -        <link xlink:href="https://github.com/matrix-org/pantalaimon/blob/master/docs/man/pantalaimon.5.md">pantalaimon(5)</link>
> +        [pantalaimon(5)](https://github.com/matrix-org/pantalaimon/blob/master/docs/man/pantalaimon.5.md)

In the future, we might want to convert this into a manpage reference.
