From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glirc: unbreak
Date: Tue, 31 May 2022 08:48:19 +0000
Message-ID: <175579.c1141854293@nixpkgs.nixlore.dev>
In-Reply-To: <175579@nixpkgs.nixlore.dev>
References: <175579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175579#issuecomment-1141854293
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, so it seems to me as if glirc v2.39 depends on an update of irc-core. So I am guessing that we will unbreak glirc only with an upcoming v2.40 release.

We have the latest version of irc-core in `haskell-updates`, does that mean it is impossible to build glirc 2.39 with any set of released packages?

Donwgrading is acceptable, I'd say, as the packages are not part of Stackage, getting them to work in some capacity is probably a win.
