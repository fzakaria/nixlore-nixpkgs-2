From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust toolchain can't build hello world crate on `aarch64-darwin`
Date: Sun, 30 Jun 2024 15:34:27 +0000
Message-ID: <206242.c2198599773@nixpkgs.nixlore.dev>
In-Reply-To: <206242@nixpkgs.nixlore.dev>
References: <206242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206242#issuecomment-2198599773
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into this with `rustc-1.78.0` in 24.05 when cross-compiling rust programs from `aarch64-darwin` to `gnu64`, but not when compiling natively on either platform. `nix build nixpkgs#legacyPackages.aarch64-darwin.pkgsCross.gnu64.static-web-server` (warning, may take half an hour or more)
