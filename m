From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Thu, 22 Jul 2021 14:42:14 +0000
Message-ID: <130441.c884968713@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-884968713
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should really write a comment above `pkgsMusl`'s and `pkgsStatic`'s definitions to make abundantly clear that the former uses native compilation (just with a different libc), and the latter uses cross-compilation.

This confuses people regularly.
