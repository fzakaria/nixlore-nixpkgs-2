From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.flask-limiter
Date: Wed, 23 Aug 2023 21:21:00 +0000
Message-ID: <250994.c1690655754@nixpkgs.nixlore.dev>
In-Reply-To: <250994@nixpkgs.nixlore.dev>
References: <250994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250994#issuecomment-1690655754
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I work without the cache. No hurry to get changes into unstable, though. I can run `nix-build` in a local `nixpkgs` checkout with the updated hash.

In case that upstream would not be expected to provide a tarball that doesn't  change, maybe there can be another way to reference an equivalent source checkout, like specifying a commit hash?
