From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Sun, 16 Jul 2023 22:07:06 +0000
Message-ID: <243619.c1637200645@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-1637200645
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is kind of orthogonal to this PR which gets `build != host, host == target` to work properly

Ah, so, first line of the PR should probably be adjusted to:

> This PR fixes all versions of GHC older than 9.6 to allow ~both building GHC as a cross-compiler and~ cross-compiling GHC itself.
