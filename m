From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Fri, 06 Nov 2020 17:01:35 +0000
Message-ID: <102662.c723190068@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-723190068
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In hindsight, I'd consider the lack of a ghc on aarch64-linux a blocker,

The problem with that was this was an issue with no clear way forward, and no predictable timeline. It didn't make sense to block the release further for a "non-tier 1" platform. Also, I was still able to get a raspberry pi running using 20.09. So ghc only came into play if you need haskell packages, or certain applications like pandoc.

Maybe next release I'll have additional documentation around verifying that the packages you need still build and are available. It's easier to deal with this during ZHF, than post release.
