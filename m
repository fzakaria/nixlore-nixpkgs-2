From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloneit: init at 0.1.0
Date: Thu, 03 Nov 2022 21:59:40 +0000
Message-ID: <199374.rc1013434829@nixpkgs.nixlore.dev>
In-Reply-To: <199374.patch.165f4bfd9b63@nixpkgs.nixlore.dev>
References: <199374@nixpkgs.nixlore.dev> <199374.patch.165f4bfd9b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199374#discussion_r1013434829
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cloneit/default.nix b/pkgs/tools/misc/cloneit/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  stdenv,
> +  openssl,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion

rustPlatform.buildRustPackage rec {
```
