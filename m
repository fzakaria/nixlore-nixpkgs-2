From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odig: Init at 0.0.9
Date: Wed, 30 Aug 2023 12:47:41 +0000
Message-ID: <241493.c1699105502@nixpkgs.nixlore.dev>
In-Reply-To: <241493@nixpkgs.nixlore.dev>
References: <241493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241493#issuecomment-1699105502
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You pretend that the topkg wrapper will be useful because dune is a popular build tool.

I strongly disagree with this affirmation. You are dismissing my point of view with no argument. You don't explain why the separation of concern and the removal of duplicated code is not a good thing.
It's a concept used in all of nixpkgs, not just with Dune.

> If the build*Package names are what is bothering you, should we think about renaming them to mk*Package?

This name seems to be common in all of nixpkgs. Perhaps we could stick with the convention for now ?

> Regarding the usefulness of this new utility, what are some other derivations that could benefit from this?

There are many derivations that use topkg: `uucd`, `asetmap`, `simple-diff`, `uunf`, `xmlm`, `rresult`, `fmt`, `gg`, `astring` and potentially 3 times more.
I've look at 1/3rd of the derivations that use `topkg` and haven't found any that deviate from the pattern abstracted by the new function.
