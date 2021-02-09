From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 11:55:49 +0000
Message-ID: <112500.c775885186@nixpkgs.nixlore.dev>
In-Reply-To: <112500@nixpkgs.nixlore.dev>
References: <112500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500#issuecomment-775885186
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added two changes:

* Cherry-picked @primeos' commit from #112402 to test `python3Packages.cryptography` with Rust support enabled.
* In `cryptography`, the `Cargo.toml` is not in `sourceRoot`. Made a small change so that `cargoRoot` can be used to specify a subdirectory relative to `sourceRoot`.
