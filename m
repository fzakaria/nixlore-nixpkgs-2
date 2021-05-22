From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Sat, 22 May 2021 12:44:35 +0000
Message-ID: <122586.c846403166@nixpkgs.nixlore.dev>
In-Reply-To: <122586@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-846403166
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nh2 is also maintaining static builds, though I think their approach is to use pkgsMusl rather than pkgsStatic due to issues like TemplateHaskell.

How does that work `pkgsMusl` is very similar to `pkgsStatic` — except it doesn't link statically.

Also if musl is ever a problem, we have `glibc.static` by now, something to investigate as well at some point.
