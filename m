From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.48.0 -> 1.49.0
Date: Thu, 07 Jan 2021 04:30:30 +0000
Message-ID: <108635.rc553103097@nixpkgs.nixlore.dev>
In-Reply-To: <108635.rc553089629@nixpkgs.nixlore.dev>
References: <108635@nixpkgs.nixlore.dev> <108635.rc553089629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108635#discussion_r553103097
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10207,14 +10207,14 @@ in
>    rust_1_45 = callPackage ../development/compilers/rust/1_45.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
>    };
> -  rust_1_48 = callPackage ../development/compilers/rust/1_48.nix {

We don't have this for rust 1.47 or 1.46 or 1.44 or any version before that. The error someone will get when trying to use rust_1_48 is good enough.
With a few exceptions there is no reason to refer to a specific Rust version, because the Rust team does a great job with their stability promises. They build _all_ crates in the crates.io registry and individually address anything that starts failing with a new Rust version with the authors.
