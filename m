From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: Allow fetching `Cargo.lock` from a different URL
Date: Thu, 13 Aug 2020 13:07:33 +0000
Message-ID: <95331.c673467508@nixpkgs.nixlore.dev>
In-Reply-To: <95331@nixpkgs.nixlore.dev>
References: <95331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95331#issuecomment-673467508
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough, this is obviously only suitable if you have a patch somewhere (which is the case when a project doesn't have a Cargo.lock and you create a local commit with a locally generated lockfile).

Another approach that may be more suitable for you is the one in e.g. `cargo-make`:

https://github.com/NixOS/nixpkgs/blob/db0540d1787fd8470f8b491b9474a3d10bcce700/pkgs/development/tools/rust/cargo-make/default.nix#L9-L22
