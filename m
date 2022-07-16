From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: build with hadrian
Date: Sat, 16 Jul 2022 19:01:20 +0000
Message-ID: <137127.c1186267035@nixpkgs.nixlore.dev>
In-Reply-To: <137127@nixpkgs.nixlore.dev>
References: <137127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137127#issuecomment-1186267035
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bgamari If we could accelerate the RTS configure stuff just a little bit, we could use neither Hadrian nor Make and keep all the easy functionality @sternenseemann is mentioning.

I'll admit, this idea still seems quite speculative to me. It's possible that some day this could be feasible but I think it would be unwise to predicate nixpkgs's support on it. I am quite skeptical that doing this in a way that is maintainable could be done before even 9.8, although I am happy to be surprised.
