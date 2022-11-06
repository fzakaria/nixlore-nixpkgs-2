From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Sun, 06 Nov 2022 19:00:07 +0000
Message-ID: <199851.c1304869629@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1304869629
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>- Is upgraded at Zach's behest, not when the community thinks it's best

With consistent testing, though…

>- Adding new packages: again, all at Zach's discretion

(Is this discretion ever actually exercised? As opposed to adding the package to the addition queue as soon as the issue fulfills the basic completeness criteria)

>Almost 6 years later: still HTTP, still MD5, and that's assuming the hashes are even checked.

SHA1 is actually provided. Checked, now that's a better question. (I think neither MD5 nor SHA1 is checked, yeah)

>The main benefit of QuickLisp is "just list your dependencies and you are good to go." But Nix offers the same.

Nope. As show the scars in _our_ infrastructure, Quicklisp works pretty well even if the deps are mislisted. Well, you need to specify things in ASDF, but this can rely on arbitrary additional methods to ASDF generic functions…

>Not to cast any shade on Zach! I met him personally and he was the loveliest person you could imagine him to be. You pretty much have to be, to volunteer this much time to the community. I'm very grateful, this isn't a protest against QuickLisp. Just an acknowledgement that Nix is a solution to the same problem, worth exploring.

By just entering more information by hand than needs to be entered by hand into quicklisp project list?
