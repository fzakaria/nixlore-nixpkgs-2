From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 06 Apr 2023 04:51:24 +0000
Message-ID: <209870.c1498488737@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1498488737
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, darwin is likely broken by a `--disable-bootstrap` flag as it's source compiler is `clang`. Ideally we should use `--disable-bootstrap` only when booter and target compilers are of the same version.

It was always my goal for this PR to have no effect at all on Darwin, because I can't test that (no hardware).

I screwed that up when I removed the conditionals that let you turn this PR on and off (the `enableExternalBootstrap` flags from the earlier versions).  My mistake.
