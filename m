From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 0.8.29 -> 0.8.30
Date: Sun, 11 Apr 2021 12:17:10 +0000
Message-ID: <118901.c817298114@nixpkgs.nixlore.dev>
In-Reply-To: <118901@nixpkgs.nixlore.dev>
References: <118901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118901#issuecomment-817298114
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in general no. With Rust 1.51.0 a new feature was introduced in Cargo which affects how crate features are resolved (https://blog.rust-lang.org/2021/03/25/Rust-1.51.0.html#cargos-new-feature-resolver). I suspect that due to this with 1.51.0 polkadot resolves dependencies slightly different which leads to the vendoring hash mismatch. I'm speculating here a bit though, I didn't check that this is what happened.
