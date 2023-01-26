From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: Fix aarch64-darwin build
Date: Thu, 26 Jan 2023 04:36:13 +0000
Message-ID: <147043.c1404555828@nixpkgs.nixlore.dev>
In-Reply-To: <147043@nixpkgs.nixlore.dev>
References: <147043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147043#issuecomment-1404555828
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this handle cross compilation ? `nix log .#pkgsCross.aarch64-darwin.ocamlPackages.ocaml` seems to show that `aarch64-apple-darwin-clang` does exist.
[ocaml-aarch64-apple-darwin-4.14.0.drv.bz2 (renamed to bypass GitHub limitation)](https://github.com/NixOS/nixpkgs/files/10506348/ocaml-aarch64-apple-darwin-4.14.0.drv.zip)
