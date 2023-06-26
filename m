From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: stop special casing aarch platforms to comply with Hydra output limit
Date: Mon, 26 Jun 2023 08:56:54 +0000
Message-ID: <239548.r1498001535@nixpkgs.nixlore.dev>
In-Reply-To: <239548@nixpkgs.nixlore.dev>
References: <239548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239548#pullrequestreview-1498001535
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Unfortunately I have not been using GHC much, and have been trying to move away from GHC-reliant software, mainly because it is a billion times faster to cross-compile my aarch64 laptop on the (x86_64) buildfarm.  Unfortunately because of template Haskell I can't build anything compiled by GHC this way, so I have sort of just been trying to eliminate anything that needs it.  Yeah, I feel guilty about that.

Also, the powerpc64 GHC bootstrap no longer works for me; the ancient binaries we've been starting from (8.something) now segfault 100% of the time instead of just "most of the time".

Reviewed-by: ghost <ghost@users.noreply.github.com>
