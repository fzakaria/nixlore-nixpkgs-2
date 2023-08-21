From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Mon, 21 Aug 2023 12:59:24 +0000
Message-ID: <250352.rc1300078424@nixpkgs.nixlore.dev>
In-Reply-To: <250352.rc1299388180@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.rc1299388180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1300078424
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -67,7 +78,9 @@ To add a package to Nixpkgs:
>  
>     Some notes:
>  
> -   - All [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes are optional, but it’s still a good idea to provide at least the `description`, `homepage` and [`license`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license).
> +   - Add yourself as the maintainer of the package.
> +
> +   - All other [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes are optional, but it’s still a good idea to provide at least the `description`, `homepage` and [`license`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license).

This document is still a bit of a mess, there's also this section on meta which is probably a better place to change: https://github.com/NixOS/nixpkgs/blob/c5d067d0f23a3412312f036a315bd3e2a8970e9b/pkgs/README.md#meta-attributes
