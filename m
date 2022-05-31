From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glirc: unbreak
Date: Tue, 31 May 2022 09:36:49 +0000
Message-ID: <175579.c1141905353@nixpkgs.nixlore.dev>
In-Reply-To: <175579@nixpkgs.nixlore.dev>
References: <175579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175579#issuecomment-1141905353
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have the latest version of irc-core in `haskell-updates`, does that mean it is impossible to build glirc 2.39 with any set of released packages?

Yes, I think it is. I've opened an [upstream issue to confirm my suspicion](https://github.com/glguy/irc-core/issues/99).

> Donwgrading is acceptable, I'd say, as the packages are not part of Stackage, getting them to work in some capacity is probably a win.

Possibly pending feedback from upstream, I am going to downgrade glirc because I don't think the issue can be resolved without a subsequent release of glirc.
