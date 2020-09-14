From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Improve `generators.toPretty`
Date: Mon, 14 Sep 2020 13:58:57 +0000
Message-ID: <97133.r487791670@nixpkgs.nixlore.dev>
In-Reply-To: <97133@nixpkgs.nixlore.dev>
References: <97133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97133#pullrequestreview-487791670
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I love this, I’ve been wanting to have multiline toPretty in forever.

Two additional things:
1) I’d leave the `if/then/else` form instead of going vial `typeOf`, since it’s more straightforward and easier to adjust.
2) I’d render lists and attrsets that only have one element on one line to be slightly more compact. From 2 elements, split onto newlines. Though that might be easier said than done …
