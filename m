From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fltk*: Bump
Date: Sun, 26 Dec 2021 19:50:37 +0000
Message-ID: <151782.r840108624@nixpkgs.nixlore.dev>
In-Reply-To: <151782@nixpkgs.nixlore.dev>
References: <151782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151782#pullrequestreview-840108624
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From an Octave Packages perspective, if they build the same as they did before, then that means all the packages are still passing all the tests that they are supposed to. I have no issue with this. Looks good to me.

With all the rebuilding done for Octave, it might be prudent to ping @doronbehar, as he is primary maintainer of Octave.

>octavePackages failures look unrelated?

I don't have a Mac to test those on, nor did I know how to cross-platform build when I originally wrote these packages, so no testing was done on/for Darwin. If they have failed for nearly a year, then that is something I should look into, but it will be some time before I can to that (probably not until June-ish). Marking it as broken is likely the most prudent move. Thanks.

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
