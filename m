From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: allow all lints
Date: Wed, 24 May 2023 15:12:52 +0000
Message-ID: <225938.c1561346848@nixpkgs.nixlore.dev>
In-Reply-To: <225938@nixpkgs.nixlore.dev>
References: <225938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225938#issuecomment-1561346848
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just talking to @estebank,who's on the Rust compiler team.  He says that he doesn't think there's currently a flag that would allow us to override `#![deny(warnings)]`, but that one could potentially be added and we could file a ticket.

So, I'd like to reframe the discussion here a little bit: leaving aside what's currently possible with the Rust tooling, what would our ideal situation be?  Would it be to drop denials from crates, but leave default denials from the compiler intact, or would it be something else?
