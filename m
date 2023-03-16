From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/../rust.section.md: fix incorrect header depths
Date: Thu, 16 Mar 2023 07:22:34 +0000
Message-ID: <187919.rc1138220443@nixpkgs.nixlore.dev>
In-Reply-To: <187919.patch.e369d78b70bb@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev> <187919.patch.e369d78b70bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919#discussion_r1138220443
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -642,7 +642,228 @@ buildPythonPackage rec {
> [...]
> -## Setting Up `nix-shell` {#setting-up-nix-shell}
> +## `buildRustCrate`: Compiling Rust crates using Nix instead of Cargo {#compiling-rust-crates-using-nix-instead-of-cargo}
> +
> +### Simple operation {#simple-operation}
> +
> +When run, `cargo build` produces a file called `Cargo.lock`,
> +containing pinned versions of all dependencies. Nixpkgs contains a
> +tool called `carnix` (`nix-env -iA nixos.carnix`), which can be used

```suggestion
tool called `crate2Nix` (`nix-shell -p crate2nix`), which can be used
```
