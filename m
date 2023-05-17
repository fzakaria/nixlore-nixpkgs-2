From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nickel: 0.3.1 -> 1.0.0, nls: init at 1.0.0
Date: Wed, 17 May 2023 14:56:32 +0000
Message-ID: <232413.c1551554402@nixpkgs.nixlore.dev>
In-Reply-To: <232413@nixpkgs.nixlore.dev>
References: <232413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232413#issuecomment-1551554402
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure about the naming of nls here. The crate itself is called [`nickel-lang-lsp`](https://crates.io/crates/nickel-lang-lsp/) and the binary is called `nls`. The crate for `nickel` itself is called [`nickel-lang`](https://crates.io/crates/nickel-lang/) and we didn't use that name, so I guess using `nls` would follow the same logic of using the binary name.
I'm also considering `nickel-lsp`, which could be argued would also follow the same logic (of removing `-lang` instead of using the binary name) but then this term isn't used anywhere else as far as I can see.

On another note, I'm wondering if these is an elegant way to update `cargoSha256` in both packages via nickel's update script. It's not a blocker for this PR, though.
