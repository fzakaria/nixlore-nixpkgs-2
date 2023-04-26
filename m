From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: allow all lints
Date: Wed, 26 Apr 2023 21:31:46 +0000
Message-ID: <225938.c1524070483@nixpkgs.nixlore.dev>
In-Reply-To: <225938@nixpkgs.nixlore.dev>
References: <225938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225938#issuecomment-1524070483
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way we could disable `#![deny(warnings)]` without disabling the deny-by-default lints @oxalica mentions?  If we could, then I think that would be cool.

Regardless, we definitely shouldn't use RUSTFLAGS to do it, but maybe there's some other way we could do it.  And we could definitely do it when we have the much-anticipated Rust compiler wrapper that everybody seems to have accepted is coming eventually.
