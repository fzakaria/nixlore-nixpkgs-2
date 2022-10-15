From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: fix glslc on aarch64-darwin
Date: Sat, 15 Oct 2022 14:06:18 +0000
Message-ID: <195466.rc996310963@nixpkgs.nixlore.dev>
In-Reply-To: <195466.patch.fe3b7c5e9dbb@nixpkgs.nixlore.dev>
References: <195466@nixpkgs.nixlore.dev> <195466.patch.fe3b7c5e9dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195466#discussion_r996310963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/shaderc/default.nix b/pkgs/development/compilers/shaderc/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, darwin, python3 }:
> +{ lib, stdenv, fetchFromGitHub, cmake, darwin, python3, autoSignDarwinBinariesHook }:

```suggestion
{ lib, stdenv, fetchFromGitHub, cmake, cctools, python3, autoSignDarwinBinariesHook }:
```
