From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sat, 26 Sep 2020 00:59:01 +0000
Message-ID: <98813.c699253232@nixpkgs.nixlore.dev>
In-Reply-To: <98813@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#issuecomment-699253232
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do this rather than using `buildRustCrate` or one of the other rust/nix builders?

- https://github.com/edolstra/import-cargo
- https://github.com/kolloch/crate2nix
- https://github.com/nmattia/naersk
- https://github.com/tenx-tech/cargo2nix
- Probably one or two others that I've forgotten.
