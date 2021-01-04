From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Mon, 04 Jan 2021 19:33:21 +0000
Message-ID: <104349.c754171998@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-754171998
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, sorry for not following up on this 😓 .

It sounds like the change @cdepillabout tried out in https://github.com/cdepillabout/nixpkgs/commit/47d19bef86481df4f52c2bf909c23940cf98973a addresses the core issue here, and it _seems_ like this would be generally useful for Nix's Haskell package expressions.

If that's the case, what do you think the best path forward towards getting something like this merged into `nixpkgs` proper would be? Ideally, it would be nice if this could be backported to `release-20.09` but I don't know anything about what that might involve (although I'd be willing to assist with this, as it's affecting a few projects at work).

If that's _not_ the case, then is there anything that needs to be explored before something like it could be merged? I'd also be willing to help here (even if it's just messing around with a branch that has this change and trying to poke at the ergonomics of the API).

---

Thanks, especially for the quick response to my initial issue and for all of the discussion. Hope y'all had a happy new year!
