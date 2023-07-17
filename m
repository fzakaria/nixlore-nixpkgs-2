From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: make rust jemalloc-sys use nixpkgs jemalloc build
Date: Mon, 17 Jul 2023 22:15:40 +0000
Message-ID: <243324.c1638962348@nixpkgs.nixlore.dev>
In-Reply-To: <243324@nixpkgs.nixlore.dev>
References: <243324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243324#issuecomment-1638962348
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does sound like the best option today.

> However for the only-prefixed-on-some-platforms version we need to exactly match the list

Perhaps this can be considered an issue that upstreams would be amenable to fixing, so then our second variant is just the system `jemalloc`.

> Then another challenge is finding all rust packages that build with jemallocator

I think the only way to find these right now is if someone like you encounters a breakage.
