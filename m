From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Thu, 22 Jul 2021 15:15:29 +0000
Message-ID: <130441.c884995469@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-884995469
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For native (non-cross) compilation as pkgsMusl does it, I am not sure if that is actually possible.

Well since `libc` is part of the platform for us, using a different libc for the built package and GHC would imply cross compilation per se.
