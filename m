From: "zombiezen" <zombiezen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bear: fix
Date: Sat, 26 Aug 2023 17:09:11 +0000
Message-ID: <238531.c1694412414@nixpkgs.nixlore.dev>
In-Reply-To: <238531@nixpkgs.nixlore.dev>
References: <238531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238531#issuecomment-1694412414
X-GitHub-Login: zombiezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a casual observer who has also encountered the problems with the `wrapper.d` directory being empty, I hacked out [a gist](https://gist.github.com/zombiezen/07bb2bc32cd065dc00a2adf93012cff5) based on this PR.

My only real contribution here is that for cross-compiling, the tests should probably be separated out from the build phase. Bear doesn't make it easy though, and I don't think I even got it working right, but for my own purposes, I don't care about the tests passing. Hope this is helpful.
