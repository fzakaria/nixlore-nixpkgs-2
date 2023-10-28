From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Sat, 28 Oct 2023 21:49:02 +0000
Message-ID: <235230.c1783927694@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1783927694
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1783927337 I left a long message on that PR that equally applies to this one.

In short, I think in the current form this PR adds to much complexity. However, if do not expand the set of normal forms as much, we an still achieve the overall goal of testing and comparability with a subset of GNU config. It's going to be a subset of what GNU config supports either way, so I think that is fine.
