From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: add callFile to make it more convenient to call files
Date: Wed, 15 Feb 2023 04:31:30 +0000
Message-ID: <215751.c1430742487@nixpkgs.nixlore.dev>
In-Reply-To: <215751@nixpkgs.nixlore.dev>
References: <215751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215751#issuecomment-1430742487
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no lib.newScope

Sorry I meant `lib.makeScope`.

It is powerful but badly under-documented.  [Here is an example](https://git.sr.ht/~amjoseph/ownerboot/tree/d90863f3/item/src/default.nix#L9) and [its motivation](https://git.sr.ht/~amjoseph/ownerboot/tree/d90863f3/doc/architecture.md#ownerboot).

> because previously you had to pass the arguments manually to all the imports

Yes, it's definitely an improvement.  Nevermind the revert request.

I think `lib.makeScope` would let us eliminate the list entirely, like @SuperSandro2000 [suggested](https://github.com/NixOS/nixpkgs/pull/215156#discussion_r1099033998).  When I have a working example I'll send a PR.
