From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unvanquished: 0.52.0 -> 0.52.1
Date: Wed, 23 Jun 2021 16:10:27 +0000
Message-ID: <127771.rc657259588@nixpkgs.nixlore.dev>
In-Reply-To: <127771.patch.d625ba1691f2@nixpkgs.nixlore.dev>
References: <127771@nixpkgs.nixlore.dev> <127771.patch.d625ba1691f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127771#discussion_r657259588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -77,15 +77,14 @@ let
> [...]
>  
> -
>    unvanquished-assets = stdenv.mkDerivation {
>      pname = "unvanquished-assets";
>      inherit version src;
>  
> -    outputHash = "sha256:1fy85cjnjk9rrqkhgx5701inff2yv14hnxglzx3209c553gn31n7";
> +    outputHash = "sha265:084jdisb48xyk9agjifn0nlnsdnjgg32si8zd1khsywd0kffplzx";

```suggestion
    outputHash = "sha256:084jdisb48xyk9agjifn0nlnsdnjgg32si8zd1khsywd0kffplzx";
```
