From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchant: Add nuspell support
Date: Mon, 09 Aug 2021 22:49:46 +0000
Message-ID: <133205.c895601745@nixpkgs.nixlore.dev>
In-Reply-To: <133205@nixpkgs.nixlore.dev>
References: <133205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133205#issuecomment-895601745
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * Did you check that this does not cause linking issues for stuff linking to enchant like aspell/hspell did?

Not exactly, I was relying on CI checks; and I checked the enchant Autoconfigure script to see how it treated aspell, hspell, hunspell and nuspell. Nuspell was treated the same as hunspell in it, so I put it in the same place as hunspell.
