From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmscout-server: add patches to support valhalla 3.4.0
Date: Sat, 19 Aug 2023 13:58:54 +0000
Message-ID: <250142.rc1299189605@nixpkgs.nixlore.dev>
In-Reply-To: <250142.patch.dfd3691ce109@nixpkgs.nixlore.dev>
References: <250142@nixpkgs.nixlore.dev> <250142.patch.dfd3691ce109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250142#discussion_r1299189605
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmscout-server/default.nix b/pkgs/applications/misc/osmscout-server/default.nix
> @@ -31,6 +47,19 @@ mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/rinigus/osmscout-server/commit/1df9d383e61dd14cbe9e5b52412a2e951cee2ee4.patch";
> +      sha256 = "sha256-h+YTyHr4RYgwH5bfVgyujSekbL2LfV8vJgVkjXT0I10=";
> +    })
> +    # Valhalla 3.4.0 support
> +    (fetchpatch {
> +      url = "https://github.com/rinigus/osmscout-server/commit/fe6562a4c3ba5da2735232ea8fdc7f71d7e7e714.patch";
> +      sha256 = "sha256-wibLTFk3cFS5mcC71TgMA9ZAAHS3mbjboFHqax6nCxs=";

```suggestion
      hash = "sha256-wibLTFk3cFS5mcC71TgMA9ZAAHS3mbjboFHqax6nCxs=";
```
