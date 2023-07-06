From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 16:21:57 +0000
Message-ID: <241741.rc1254664816@nixpkgs.nixlore.dev>
In-Reply-To: <241741.r1516790001@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.r1516790001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254664816
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, zig, mktemp }:
> +
> +{ strictDeps ? true
> +, nativeBuildInputs ? [ ]
> +, enableParallelBuilding ? true
> +, meta ? { }
> +
> +, zigDefaultBuildFlags ? "-Drelease-safe -Dcpu=baseline"

```suggestion
, zigDefaultBuildFlags ? [ "-Drelease-safe" "-Dcpu=baseline" ]
```
