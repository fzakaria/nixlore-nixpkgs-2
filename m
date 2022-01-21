From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Fri, 21 Jan 2022 14:27:45 +0000
Message-ID: <154046.c1018551287@nixpkgs.nixlore.dev>
In-Reply-To: <154046@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#issuecomment-1018551287
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm very much in favor of merging such a change. Should probably target haskell-updates branch though.

Let's do `master`, so it hits the `aarch64-darwin` jobset right away.

@hexagonal-sun Are you interested in porting this to GHC 9.0.2 as well? It also supports aarch64-darwin via LLVM now.
