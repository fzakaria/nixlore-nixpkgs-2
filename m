From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Wed, 12 May 2021 11:57:28 +0000
Message-ID: <116690.c839712114@nixpkgs.nixlore.dev>
In-Reply-To: <116690@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#issuecomment-839712114
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > * `origin` is not a very informative name. `version` sounded better, but I do understand the problem. Can we think of a better name?
> > 
> > 
> > That's the best name I could come with: `src` or any already used attribute name is excluded, and variations that are too close (like `source` for example) would be clumsy IMO. I'm open to suggestions though.
> 
> What about `sourceOverride`? Not very simple but at least the purpose is clear.

I don't like it... (too verbose, and not clear to me).
I'm thinking about `shortSrc` or `fixSrc`...
but I still like `origin` better
