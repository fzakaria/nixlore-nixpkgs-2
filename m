From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/../rust.section.md: fix incorrect header depths
Date: Fri, 10 Mar 2023 15:27:01 +0000
Message-ID: <187919.rc1132523271@nixpkgs.nixlore.dev>
In-Reply-To: <187919.patch.e369d78b70bb@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev> <187919.patch.e369d78b70bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919#discussion_r1132523271
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -686,7 +686,7 @@ $ cargo build
>  $ cargo test
>  ```
>  
> -## Using community maintained Rust toolchains {#using-community-maintained-rust-toolchains}
> +#### Using community maintained Rust toolchains {#using-community-maintained-rust-toolchains}

This is not part of "Setting up `nix-shell`", it should belong to its own section where "Using Rust nightly with `nix-shell`" and "Using Rust nightly in a derivation with `buildRustPackage`" are its subsections
