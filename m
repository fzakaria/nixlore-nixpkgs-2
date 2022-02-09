From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-language-server: make linking configureable in wrapper
Date: Wed, 09 Feb 2022 19:43:39 +0000
Message-ID: <158669.c1034128859@nixpkgs.nixlore.dev>
In-Reply-To: <158669@nixpkgs.nixlore.dev>
References: <158669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158669#issuecomment-1034128859
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To get better caching in that case: I wonder: Do we need the remove references part if the closure size is screwed anyways?

Probably at least the ghc one should be removed as it would probably cause some level of incorrectness. Not sure about the data output ones (why are they even there?).
