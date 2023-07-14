From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.70.0 -> 1.71.0
Date: Fri, 14 Jul 2023 17:35:16 +0000
Message-ID: <243283.rc1263979068@nixpkgs.nixlore.dev>
In-Reply-To: <243283.patch.8f4874ca39dc@nixpkgs.nixlore.dev>
References: <243283@nixpkgs.nixlore.dev> <243283.patch.8f4874ca39dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243283#discussion_r1263979068
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -75,6 +75,7 @@ in stdenv.mkDerivation rec {
>      "--release-channel=stable"
>      "--set=build.rustc=${rustc}/bin/rustc"
>      "--set=build.cargo=${cargo}/bin/cargo"
> +    "--tools=rustc"

This is sweet.
