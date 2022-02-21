From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] meson: add Rust cross support
Date: Mon, 21 Feb 2022 11:30:37 +0000
Message-ID: <159064.c1046779530@nixpkgs.nixlore.dev>
In-Reply-To: <159064@nixpkgs.nixlore.dev>
References: <159064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159064#issuecomment-1046779530
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I _really_ want to avoid any more build-system specific builder functions, because they don't compose, and make it difficult to handle packages with multiple build systems.  (`buildRustPackage` is a prime example of this and I'd really like to be rid of it one day.)

What's the problem with a target-sensitive Meson?  It's tiny and builds in seconds.
