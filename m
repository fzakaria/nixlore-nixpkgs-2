From: "madscientist159" <madscientist159@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Mon, 01 Aug 2022 20:13:40 +0000
Message-ID: <170215.c1201665154@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1201665154
X-GitHub-Login: madscientist159
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As a bit of background, as far as we've been able to determine the failure to upstream is not on technical grounds, it's contractual / political as it relates to Chrome and DRM (EME / Hollywood streaming).
> 
> Huh, so Google will reject platform enablement patches unless they decide to spend the time making their DRM work?

It's worse than that...for their DRM to work they have to have at least some low-level full-access component on the platform that they (or their partners) control.  So, no enablement for owner controlled platforms full stop, as far as I can tell -- the dominant hardware for each architecture must be fully vendor controlled (signing keys, etc.) for support to be added in the first place.

RISC-V will be an interesting litmus test here.

> > To some extent we have all already lost the larger war for owner controlled / private systems and software, what is left is more of a resistance movement than anything else, and patching out vendor control / third party spyware is probably going to be the norm going forward. At least until Pluton etc. stop even that outside of the very few remaining fully open firmware systems...and those may end up blocked from commercial parts of the Web for not having vendor attestation under vendor control...
> 
> That's a depressing thought. Sad that Google, the company who built their empire on the back of the open web of the early 2000s is now the one holding the entire ecosystem hostage. It would be funny if not for the fact that so much basic societal infrastructure is built on it.
> 
> Never thought I'd say this, but I hope at some point some governments in the democratic world outside the US band together and make independence from the US tech oligarchy a matter of national sovereignty, as they should have years ago.

Just a little reminder that not all US tech companies are evil -- Raptor is one of the few that wants to restore owner control and privacy. :wink:  That said, yes, the "as a service" model really needs to be reigned in with new legislation IMO -- the EU seems to be taking concrete steps in that direction, but the US legislature is still answering to Hollywood and related interests.
