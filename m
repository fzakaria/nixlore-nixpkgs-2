From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Wed, 23 Aug 2023 09:27:28 +0000
Message-ID: <250352.rc1302743716@nixpkgs.nixlore.dev>
In-Reply-To: <250352.rc1299388180@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.rc1299388180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1302743716
X-GitHub-Login: zimbatm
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

I added the license question in the filters: d7b1941ca8c50ff500474bb864b634e921b41dd7

Agreed, once this is merged, I think we should re-format the doc with a focus on the contributor experience, and how they access that information.
