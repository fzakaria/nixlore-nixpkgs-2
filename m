From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 10:57:36 +0000
Message-ID: <112500.c775854738@nixpkgs.nixlore.dev>
In-Reply-To: <112500@nixpkgs.nixlore.dev>
References: <112500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500#issuecomment-775854738
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hook is cargo/rust version dependent, not? Maybe then keep it as a part of `rustPlatform` so we don't mix rust/cargo versions in a build.

It should be, the hook is defined in `make-rust-platform.nix`, and uses rust/cargo from the Rust platform. Or did you mean in the `tokenizers` derivation (let it take `rustPlatform` as an argument)?
