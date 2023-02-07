From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcaddy: 0.3.1 -> 0.3.2, add indeednotjames as maintainer
Date: Tue, 07 Feb 2023 15:20:11 +0000
Message-ID: <215133.c1420951638@nixpkgs.nixlore.dev>
In-Reply-To: <215133@nixpkgs.nixlore.dev>
References: <215133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215133#issuecomment-1420951638
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (a) why did you initially not split these up

As for the `xcaddy version` fix, I think because I remembered other PRs fixing build info/reporting (at least in golang) not splitting it either.
E.g. caddy pre-#192351 reported `(devel)` (and later an empty string) as well iirc.
Its version info patch wasn't really specific to `2.6.0 -> 2.6.1` either.

And I think I came across multiple other similar cases as well.
So I tried to copy what others did, I guess.

But I agree with you that it makes sense to split them!

---

> (b) why did you not split/think of the maintainer addition as a separate change? Thank you!

Similar to (a):
I remember other maintainers added themselves in a single commit along with the actual change as well.
Something that could be split into two (since they aren't logically connected), but it seems to be a very common thing to just sweep under the rug (or in this case, commit).

But again, I agree with you that it makes sense to split them :)

---

> Also, can you append to the list instead of adding yourself (assumingely) alphabetically? I believe that's more common.

Alphabetically, yes.
Did change it now, but I thought that would be more common O.o
