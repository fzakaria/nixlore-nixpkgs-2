From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: expose tunable configuration options for integral generation
Date: Fri, 02 Dec 2022 19:41:25 +0000
Message-ID: <202658.rc1038470429@nixpkgs.nixlore.dev>
In-Reply-To: <202658.patch.e8e5cba9414c@nixpkgs.nixlore.dev>
References: <202658@nixpkgs.nixlore.dev> <202658.patch.e8e5cba9414c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202658#discussion_r1038470429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -52,23 +155,44 @@ let
> [...]
> +        --with-cartgauss-ordering=${cartGaussOrd}
> +        --with-shgauss-ordering=${shGaussOrd}
> +        --with-shell-set=${shellSet}
> +        ${optionalString eri3PureSh "--enable-eri3-pure-sh"}
> +        ${optionalString eri2PureSh "--enable-eri2-pure-sh"}
> +      )
> +
> +      echo $configureFlagsArray

```suggestion
```
