From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Sun, 22 Oct 2023 12:10:00 +0000
Message-ID: <235230.c1774077058@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1774077058
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgsCross.mingwW64._7zz` which used to build, now fails at eval.

Yeah, rebasing past the `gnu-config` bump caused that.

The `gnu-config` commit which caused the problem you observe was (partially) reverted upstream, so I've bumped `gnu-config` again in https://github.com/NixOS/nixpkgs/pull/262682 in order to pick that up.  Will rebase once https://github.com/NixOS/nixpkgs/pull/262682 is merged and then this should be good again.
