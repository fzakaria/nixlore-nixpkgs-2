From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/../rust.section.md: fix incorrect header depths
Date: Fri, 17 Mar 2023 19:24:14 +0000
Message-ID: <187919.rc1140627837@nixpkgs.nixlore.dev>
In-Reply-To: <187919.rc1138223070@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev> <187919.rc1138223070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919#discussion_r1140627837
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -642,7 +642,228 @@ buildPythonPackage rec {
>  }
>  ```
>  
> -## Setting Up `nix-shell` {#setting-up-nix-shell}
> +## `buildRustCrate`: Compiling Rust crates using Nix instead of Cargo {#compiling-rust-crates-using-nix-instead-of-cargo}

I resolved this by simply eliminating all references to `crate2nix` other than linking to its docs.  `buildRustCrate` is the only thing we should be documenting since it is the only thing that is part of nixpkgs.
