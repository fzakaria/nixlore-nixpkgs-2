From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{math-functions,mockery}: dontCheck
Date: Mon, 06 Jul 2020 00:10:12 +0000
Message-ID: <92374.c653957930@nixpkgs.nixlore.dev>
In-Reply-To: <92374@nixpkgs.nixlore.dev>
References: <92374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92374#issuecomment-653957930
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam Thanks for sending these.

In general, these types of PRs should go to `haskell-updates`, but since this is a channel blocker, I guess it is okay in `master`.

However, could you add some comments (and possibly report upstream?) why `dontCheck` is only needed on darwin?

----------------------------

_edit_: Oh, I see there is a link to an upstream issue for `math-functions`.  Could you add the same thing for `mockery`?

After that, I'd be happy for this to be merged in.
