From: "mehmooda" <mehmooda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 18:47:56 +0000
Message-ID: <176694.rc891596353@nixpkgs.nixlore.dev>
In-Reply-To: <176694.rc891071649@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.rc891071649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891596353
X-GitHub-Login: mehmooda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo_cross.nix b/pkgs/development/compilers/rust/cargo_cross.nix
> @@ -0,0 +1,23 @@
> +
> +{stdenv, pkgsBuildBuild, makeShellWrapper, cacert, rustc}:
> +
> +stdenv.mkDerivation {

I've updated to runCommand, and inherited meta
