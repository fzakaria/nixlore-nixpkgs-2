From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build-support/rust: Fix sysroot for cross
Date: Mon, 08 Nov 2021 20:54:51 +0000
Message-ID: <145107.rc745085356@nixpkgs.nixlore.dev>
In-Reply-To: <145107.patch.05efb8ed913d@nixpkgs.nixlore.dev>
References: <145107@nixpkgs.nixlore.dev> <145107.patch.05efb8ed913d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145107#discussion_r745085356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/sysroot/src.nix b/pkgs/build-support/rust/sysroot/src.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, rustPlatform, buildPackages
> +, originalCargoToml ? null
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "cargo-src";
> +  preferLocalBuild = true;
> +  phases = [ "installPhase" ];

```suggestion
```
Please use dont* equivalents.
