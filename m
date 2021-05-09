From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages
Date: Sun, 09 May 2021 22:19:54 +0000
Message-ID: <122286.c835908538@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286#issuecomment-835908538
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also consider this: https://hackage.haskell.org/upload
> 
> > The code and other material you upload and distribute via this site must be under an open source license.
> 
> So IANAL but I assume we are pretty safe with assuming that all packages on Hackage are somehow Open Source licensed.

I'm no lawyer, so I am unsure whether this actually enough assurance for us. Hackage does not actively verify that this is the case as far as I am aware.

> I am curious about other opinions but (until I here new arguments) I vote for enabling builds of those packages.
> 
> I am totally happy with maintaining a deny-list of packages where we know that we don‘t have the right to distribute them. But since we are processing packages in an automated fashion I can‘t imagine that we will get in a lot of trouble if we assume that it’s not the case.

I also would think that it is an unreasonable amount of work to  figure out unclear and inconsistent license identifiers. In cases where we care about it, I think it is more productive to convince upstream to finally switch to SPDX-license identifiers which we can process properly and are not ambiguous.
