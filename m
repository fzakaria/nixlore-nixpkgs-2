From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Generalize builder to any-bsd setup hook
Date: Thu, 22 Apr 2021 09:34:41 +0000
Message-ID: <119916.c824691049@nixpkgs.nixlore.dev>
In-Reply-To: <119916@nixpkgs.nixlore.dev>
References: <119916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119916#issuecomment-824691049
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> What's the point of netBSDSetupHook?
>
> I recall a few things did `NETBSDSRCDIR` and not just `BSDSRCDIR`
> (perhaps not intentionally). So I put that back.

Hmm, do you have an example?  I looked through the NetBSD sources and
didn't see anywhere it was used outside a Makefile, and saw almost no
use of make -e, so I'd be curious to know what needs it.
