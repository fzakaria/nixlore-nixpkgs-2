From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/../rust.section.md: fix incorrect header depths
Date: Sat, 11 Mar 2023 14:53:07 +0000
Message-ID: <187919.c1464928091@nixpkgs.nixlore.dev>
In-Reply-To: <187919@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919#issuecomment-1464928091
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still a bit unsure about this change
- There is no "Compiling Rust crates using Nix instead of Cargo", and now all sections are under `buildRustPackage`
- IMO it makes sense for "Compiling non-Rust packages that include Rust code" to be in its own section, as it is not part of `buildRustPackage`
- Despite mentioning `buildRustCrate`, "Setting up `nix-shell`" doesn't seem to be specific to `buildRustCrate`, and should 
- Same for "Using community maintained Rust toolchains", it probably shouldn't be part of `buildRustPackage` or `buildRustCrate` sections
