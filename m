From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] step-ca: 0.15.15 -> 0.16.0
Date: Sat, 14 Aug 2021 18:39:40 +0000
Message-ID: <131958.c898943143@nixpkgs.nixlore.dev>
In-Reply-To: <131958@nixpkgs.nixlore.dev>
References: <131958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131958#issuecomment-898943143
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle What's you opinion on merging?

I asked on matrix:
> Anybody has an opinion on whether to merge the backport https://github.com/NixOS/nixpkgs/pull/131958? I would argue it falls under the critera for backporting "Security critical applications (E.g. firefox)" as it's a certificate authority and upstream only supports the latest version. They also say it contains no breaking changes (I contacted them in https://github.com/smallstep/docs/issues/110).

Somebody replied
> our policy seems to support back-porting this case (just my 2-cents)

Otherwise a few reads but no replies.

I personally would prefer backporting.

This will come up in the future again so maybe also your general opinion on this package?
