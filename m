From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vendored crates with known vulnerabilities in Rust packages
Date: Wed, 13 Oct 2021 00:31:01 +0000
Message-ID: <141368.c941797289@nixpkgs.nixlore.dev>
In-Reply-To: <141368@nixpkgs.nixlore.dev>
References: <141368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141368#issuecomment-941797289
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo-embed` is secure with the current feature set used in nixpkgs:
https://github.com/NixOS/nixpkgs/blob/615989e078ae8b21a948d3d1c05b40da730ffb4d/pkgs/development/tools/rust/cargo-embed/default.nix#L28

All 3 vulnerabilities come from dependencies that are added when built with the sentry feature (used to report crash data).

Edit: `cargo-flash` is also secure for the same reasons.
