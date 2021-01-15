From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:46:48 +0000
Message-ID: <109461.c761053258@nixpkgs.nixlore.dev>
In-Reply-To: <109461@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#issuecomment-761053258
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please split init: experimental yosys-{bluespec, ghdl} plugins into two commits like yosys-bluespec: init at X.

Sorry, but I don't see a point in this at all. In fact I would argue my current version is superior: the singular commit gives complete rational for the change and its design (vs scoping plugins in a different attrset or lambda) and splitting the two is pointless in light of this, even if it's a more standard form. That said, the commit message could still be better.

> TLDR: Why did you revert the merge? Maybe just revert the individual commits?

Sorry, but no. I'm not about to get into debates about the merits of revert styles (of all things...), but that aside, I'll just ask: why would I want to revert 15 individual commits instead of just reverting 1?
