From: "Shnatsel" <Shnatsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust/cargo.nix: fix `pkgsCross.*.cargo` again
Date: Sun, 23 Apr 2023 12:42:12 +0000
Message-ID: <227683.c1519058687@nixpkgs.nixlore.dev>
In-Reply-To: <227683@nixpkgs.nixlore.dev>
References: <227683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227683#issuecomment-1519058687
X-GitHub-Login: Shnatsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Author of `cargo auditable` here :wave: 

Cross-compilation is implemented; if it doesn't work, that's a serious bug. Could you post a command reproducing the issue with `cargo auditable` alone, without the nix scaffolding? 

Ideally I'd also like to track it as a [github issue](https://github.com/rust-secure-code/cargo-auditable/issues), but I can file that myself.
