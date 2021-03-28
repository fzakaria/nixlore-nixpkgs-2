From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Sun, 28 Mar 2021 21:25:53 +0000
Message-ID: <117895.rc602934740@nixpkgs.nixlore.dev>
In-Reply-To: <117895.patch.f81b3cd9b59a@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev> <117895.patch.f81b3cd9b59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#discussion_r602934740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -1,4 +1,5 @@
> -{ lib, stdenv, nixosTests, fetchurl, oniguruma }:
> +{ lib, stdenv, nixosTests, fetchurl, autoreconfHook
> +, oniguruma, onigurumaSupport ? true }:

```suggestion
, onigurumaSupport ? true, oniguruma }:
```
