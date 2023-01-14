From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripasso-cursive: 0.5.2 -> 0.6.2
Date: Sat, 14 Jan 2023 22:07:11 +0000
Message-ID: <210750.rc1070433086@nixpkgs.nixlore.dev>
In-Reply-To: <210750.patch.cc1abe358737@nixpkgs.nixlore.dev>
References: <210750@nixpkgs.nixlore.dev> <210750.patch.cc1abe358737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210750#discussion_r1070433086
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ripasso/cursive.nix b/pkgs/tools/security/ripasso/cursive.nix
> @@ -1,26 +1,29 @@
> -{ stdenv, lib, rustPlatform, fetchFromGitHub, pkg-config, ncurses, python3, openssl, libgpg-error, gpgme, xorg, AppKit, Security, installShellFiles }:
> +{ stdenv, lib, rustPlatform, fetchFromGitHub, pkg-config, python3, openssl, libgpg-error, gpgme, xorg, nettle, llvmPackages, clang, AppKit, Security, installShellFiles }:

```suggestion
{ stdenv, lib, rustPlatform, fetchFromGitHub, pkg-config, python3, openssl, libgpg-error, gpgme, xorg, nettle, clang, AppKit, Security, installShellFiles }:
```
llvmPackages is prob not needed, as it's not referenced below
