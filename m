From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: cargoSha256 can't be matched
Date: Mon, 10 Aug 2020 18:23:42 +0000
Message-ID: <95087.c671513595@nixpkgs.nixlore.dev>
In-Reply-To: <95087@nixpkgs.nixlore.dev>
References: <95087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95087#issuecomment-671513595
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jonringer. I see this is even documented:

> When the Cargo.lock, provided by upstream, is not in sync with the Cargo.toml, it is possible to use cargoPatches to update it. All patches added in cargoPatches will also be prepended to the patches in patches at build-time.

I completely missed that option already exists.

I was able to fix the problem with patch and made this all work, thanks a lot.
