From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Wed, 11 Nov 2020 20:29:24 +0000
Message-ID: <102662.c725645133@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-725645133
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be. It doesn't save any builds though, so I wouldn't bother.

Most of the builds are because of tzdata and shadow, not the darwin ghc rebuild, which seems to be quite independent. Nonetheless some packages will depend on both, so we're saving some build time by combining these changes.

Also if the darwin-only comment happens to stick around, it's not so bad because it will be made irrelevant by the next release.

I'd say there's not much we can do to improve things now.
