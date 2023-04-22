From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust/cargo.nix: fix `pkgsCross.*.cargo` again
Date: Sat, 22 Apr 2023 21:38:25 +0000
Message-ID: <227683.rc1174467045@nixpkgs.nixlore.dev>
In-Reply-To: <227683.patch.0ac955ad63e2@nixpkgs.nixlore.dev>
References: <227683@nixpkgs.nixlore.dev> <227683.patch.0ac955ad63e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227683#discussion_r1174467045
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
> @@ -1,4 +1,6 @@
> -{ lib, fetchFromGitHub, makeRustPlatform, rustc, cargo, installShellFiles }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub, makeRustPlatform, rustc, cargo, installShellFiles }:

```suggestion
{ lib, fetchFromGitHub, makeRustPlatform, rustc, cargo, installShellFiles, stdenv }:
```
