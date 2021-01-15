From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 17:19:58 +0000
Message-ID: <109461.c761071520@nixpkgs.nixlore.dev>
In-Reply-To: <109461@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#issuecomment-761071520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the singular commit gives complete rational for the change and its design (vs scoping plugins in a different attrset or lambda) and splitting the two is pointless in light of this, even if it's a more standard form.

The name of the commit is at least wrong and generally we do one package per commit except for treewide changes. 

> Sorry, but no. I'm not about to get into debates about the merits of revert styles (of all things...), but that aside, I'll just ask: why would I want to revert 15 individual commits instead of just reverting 1?

Because you revert adding you as a maintainer and then adding you back. This will probably create some confusion and getting a merge conflict between those commits will probably be harder to resolve then individual reverts. You remove python packages we could keep and fine control is better than using a big bazooka. 

I would appreciate it if people would stop bikesheeding about almost everything lately.
