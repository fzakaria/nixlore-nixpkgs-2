From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Wed, 16 Aug 2023 15:12:52 +0000
Message-ID: <235230.c1680802042@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1680802042
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I very much appreciate you doing this work, @amjoseph-nixpkgs. What I don't like is just what feels to me like excessive "Postel's Law"-ing where the parser is IMO made more complex because of some idiosyncrasy of history that we can just fix. This includes (again to me) oddities both in GNU config and our `examples.nix`.

I think a good compromise then is simply exclude from the generated test cases anything where we disagree, and get the rest merged, and then we can come back to that stuff later.

CC @sternenseemann
