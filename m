From: "dankamongmen" <dankamongmen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notcurses: 2.4.2 -> 2.4.8
Date: Tue, 26 Oct 2021 17:55:29 +0000
Message-ID: <143031.c952175611@nixpkgs.nixlore.dev>
In-Reply-To: <143031@nixpkgs.nixlore.dev>
References: <143031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143031#issuecomment-952175611
X-GitHub-Login: dankamongmen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > readline is still referenced in code https://github.com/dankamongmen/notcurses/search?q=readline tough
> > 
> > 
> > take a closer look at those matches
> 
> the `tools/builddefs.in` is a good one; i'm pruning that upstream now. but it's not going to have any effect on anything. the rest aren't uses of readline.

https://github.com/dankamongmen/notcurses/commit/44ec1352cdf481e5a0c63186421795e57dd1b1f6. again, inconsequential to the subject at hand, but thanks for the heads-up! removed.
