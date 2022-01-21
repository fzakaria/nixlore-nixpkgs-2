From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Fri, 21 Jan 2022 14:25:45 +0000
Message-ID: <154046.r859522304@nixpkgs.nixlore.dev>
In-Reply-To: <154046@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#pullrequestreview-859522304
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, a couple of things, though:

Commit message should start with `haskell.compiler.ghc8107: `

I obviously haven't tested this, can someone build the following packages on `aarch64-darwin` to test:

* only separate data output (e.g. `gopher-proxy`)
* separate bin and data output (e.g. `niv`)
* separate bin output only (e.g. `ghcid`)
