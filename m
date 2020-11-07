From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.1.645 -> 1.10.1.727
Date: Sat, 07 Nov 2020 10:47:29 +0000
Message-ID: <102272.c723430051@nixpkgs.nixlore.dev>
In-Reply-To: <102272@nixpkgs.nixlore.dev>
References: <102272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102272#issuecomment-723430051
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay. That would have to be a different PR, because the lumo problem is not a clojure problem, AFAICS.

I agree, lumo issues have nothing to do with this PR.
Also, lumo was abandoned, his creator moved away from the clojure ecosystem, and said he has no intention to maintain it (see https://github.com/anmonteiro/lumo/issues/492#issuecomment-564296959)

 I think we should remove lumo from nixpkgs at some point (it was removed from homebrew, see https://github.com/Homebrew/homebrew-core/commit/f0520924fe2da50ce6657fcdcb8a46ace7475578). In my opinion, graalvm and babashka are better alternatives to lumo, and I don't see a reason - for new projects - to pick lumo over it. I'd like to know @hlolli opinion about it, does make sense to you to continue maintaining lumo?
