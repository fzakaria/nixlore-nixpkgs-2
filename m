From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] haskellPackages: update stackage and hackage
Date: Mon, 26 Jul 2021 02:50:02 +0000
Message-ID: <130424.c886331148@nixpkgs.nixlore.dev>
In-Reply-To: <130424@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424#issuecomment-886331148
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm passing over control of this PR to @sternenseemann, who will be in charge of this process from today til 2021-08-08.

Here's what still needs to be either fixed or marked as broken before merging this PR in.  Note that we give maintainers 7 days after the first time they've been notified that their packages are failing to build, so I've also included how many days ago the maintainers were first notified on this thread:

- agda packages @alexarice @laMudri @turion @ryanorendorff.  First notified 3 days ago.  I feel like I saw a PR marking these broken?
- `pkgsMusl.haskell.compiler` and `muslGHCs` @nh2.  First notified 4 days ago.  It looks like these are broken because `Python3` is failing to compile with musl.
