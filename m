From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dev agda shellfor
Date: Wed, 16 Sep 2020 12:31:39 +0000
Message-ID: <98087.c693373863@nixpkgs.nixlore.dev>
In-Reply-To: <98087@nixpkgs.nixlore.dev>
References: <98087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98087#issuecomment-693373863
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha. I hadn't even heard of `passthru.env` until now. It seems undocumented. There is a `shellFor` as well for Haskell, though. Not sure which one is more general, but I believe `shellFor`. It at least has a test, it seems.

In Haskell's `shellFor` it's possible to add a list of packages, in fact, and also further dev tools like editors, linters etc., maybe we want that here as well?

We could actually have both, a `shellFor` and an `env` which calls `shellFor`. What do you think?
