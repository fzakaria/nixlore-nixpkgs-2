From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo-fuzz fails to build
Date: Wed, 05 Aug 2020 14:25:08 +0000
Message-ID: <94690.c669224373@nixpkgs.nixlore.dev>
In-Reply-To: <94690@nixpkgs.nixlore.dev>
References: <94690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94690#issuecomment-669224373
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @marsam, who I think did the latest version bump? That said it's probably enough to just disable tests, as if the tests require a nightly toolchain then we can't provide it anyway (and most likely don't want to use RUST_BOOTSTRAP)

Unfortunately I won't have the time to investigate this soon, sorry, but feel free to poke me for review on a PR fixing this.
