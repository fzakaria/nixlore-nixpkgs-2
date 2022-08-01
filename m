From: "madscientist159" <madscientist159@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Mon, 01 Aug 2022 18:41:05 +0000
Message-ID: <170215.c1201573219@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1201573219
X-GitHub-Login: madscientist159
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was aware of the issues with upstreaming ppc64le support to chromium. I think it's ironic coming from the company that was building POWER9 OCP servers, but as we say in German "the left hand doesn't know what the right hand is doing" in big organizations.
> 
> Personally, I have the patches to qtwebengine in a local overlay, not messy enough to need patches in nixpkgs directly.

As a bit of background, as far as we've been able to determine the failure to upstream is not on technical grounds, it's contractual / political as it relates to Chrome and DRM (EME / Hollywood streaming).  Some relevant discussion is here:

https://forums.raptorcs.com/index.php/topic,175.msg2970.html#msg2970

Raptor would very much like to see the patches carried downstream where possible.

To some extent we have all already lost the larger war for owner controlled / private systems and software, what is left is more of a resistance movement than anything else, and patching out vendor control / third party spyware is probably going to be the norm going forward.  At least until Pluton etc. stop even that outside of the very few remaining fully open firmware systems...and those may end up blocked from commercial parts of the Web for not having vendor attestation under vendor control...
