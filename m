From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/../rust.section.md: fix incorrect header depths
Date: Thu, 16 Mar 2023 07:25:55 +0000
Message-ID: <187919.rc1138223070@nixpkgs.nixlore.dev>
In-Reply-To: <187919.patch.e369d78b70bb@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev> <187919.patch.e369d78b70bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919#discussion_r1138223070
X-GitHub-Login: Mic92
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

```suggestion
## `buildRustCrate`: Compiling Rust crates using Nix instead of Cargo {#compiling-rust-crates-using-nix-instead-of-cargo}

Note that crate2nix needs re-implements build logic from cargo. This method can fail for crates that rely on features not implemented by `buildRustCrate` or `crate2nix` yet as described in the [restriction section](https://github.com/kolloch/crate2nix#known-restrictions) of crate2nix.
```
