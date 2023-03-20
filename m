From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 20 Mar 2023 08:33:14 +0000
Message-ID: <222142.r1348018395@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#pullrequestreview-1348018395
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Awesome! Very quick comment before we go through the review proper: we must stick with TeX Live 2022 and use the historic mirrors (because texlive.info is a single personal server, not mirrored). As a general rule, stable channels should always go for 'tlnet-final'. It's enough to go back to 19 March in this case as you can see from the header of `texlive.tlpdb` (I can send you the few different fixed hashes, you don't need to recompute them all).

PS: I was also building the fixed hashes, we should on Discourse coordinate next time!
