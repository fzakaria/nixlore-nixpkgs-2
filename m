From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix rust nondeterminism
Date: Mon, 02 May 2022 03:13:18 +0000
Message-ID: <170981.c1114454260@nixpkgs.nixlore.dev>
In-Reply-To: <170981@nixpkgs.nixlore.dev>
References: <170981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170981#issuecomment-1114454260
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>rustc does attempt to provide reproducible builds 

wasn't aware this was a bit-for-bit goal; then fair enough

>Rust's macro system may be powerful enough that you could make a nondeterministic crate even in the Nix sandbox

Just as a bit of trivia, this is actually very simple to do: so simple some crates do it on accident which ends up being pretty unfun experience. For example https://github.com/JelteF/derive_more/issues/177 but there are more examples.
