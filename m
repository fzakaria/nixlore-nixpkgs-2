From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Tue, 18 May 2021 08:08:47 +0000
Message-ID: <122158.c842954781@nixpkgs.nixlore.dev>
In-Reply-To: <122158@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#issuecomment-842954781
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think that this should already work with the hookification of `buildRustPackage` that I did earlier this year. `cargo-setup-hook` picks up the `cargoDeps` in multi-language derivations and `importCargoLock` should work as a drop-in replacement for `fetchCargoTarball`. But I’ll test this tomorrow to ensure that it works properly.
> 
> Works with the hooks as expected. I have added a Rust/Python project using `buildPythonPackage` as an additional test case:
> 
> https://github.com/NixOS/nixpkgs/blob/ff470c3a09fe95673108c9d7e3ad31a12d61d5ca/pkgs/build-support/rust/test/import-cargo-lock/maturin/default.nix#L20

Added this to the documentation now as well.
