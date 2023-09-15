From: "algernon" <algernon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: Optional TLS support & other changes
Date: Fri, 15 Sep 2023 23:27:36 +0000
Message-ID: <243131.c1722016144@nixpkgs.nixlore.dev>
In-Reply-To: <243131@nixpkgs.nixlore.dev>
References: <243131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243131#issuecomment-1722016144
X-GitHub-Login: algernon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unit tests are very much welcome. Integration testing with the server on the other hand is better relegated to a `passthru.tests` test, if included at all, and isn't something we spend too much time on.
> 
> I'd say include the json dep. :)

Done & done, force pushed the branch, with unit tests enabled & `withJSON` defaulting to true (can still be disabled).

> EDIT: i just noticed you reverted the version bump. Any specific reason?

I didn't? I mean, it's still the same as current master: 2.1.1, the latest upstream version. This PR originally bumped the version, yes, along with the other changes. But another PR (#253007) has been merged meanwhile that did the version bump, so it's no longer relevant here.
