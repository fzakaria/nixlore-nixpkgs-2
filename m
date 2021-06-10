From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Thu, 10 Jun 2021 01:06:39 +0000
Message-ID: <126382.c858202786@nixpkgs.nixlore.dev>
In-Reply-To: <126382@nixpkgs.nixlore.dev>
References: <126382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126382#issuecomment-858202786
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For stack, however, I am a bit sceptical: They develop their nix integration completely independently from us which doesn't always lead to too happy outcomes, so I'm not sure if we really should endorse its use as part of the documentation of our infrastructure.

I haven't closely read through what you have so far, but just to comment on this point: I think linking to their documentation should be sufficient: https://docs.haskellstack.org/en/stable/nix_integration/

------------------------------------------

It is sort of off topic, but it might also be nice to add a short section that explicitly says that Cabal "nix-style builds" don't involve Nix in any way: https://cabal.readthedocs.io/en/latest/nix-local-build-overview.html.  I've seen this question come up a few times.  It'd be nice to have a canonical place to point to when people ask about this.  Although now that I think about it, this would probably go better in the Cabal manual...

Somewhat confusingly, Cabal also has Nix integration: https://cabal.readthedocs.io/en/latest/nix-integration.html

----------------------------

Also, just so we have links to issues, this PR is for https://github.com/NixOS/nixpkgs/issues/121403.
