From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Sat, 19 Aug 2023 01:29:32 +0000
Message-ID: <235230.c1684643467@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1684643467
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think a good compromise then is simply exclude from the generated test cases anything where we disagree

Then what's the point of the tests?  They will pass trivially, because you're deliberately throwing out the cases where they fail.  Why bother running them?
