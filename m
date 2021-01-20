From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add function argument order convention
Date: Wed, 20 Jan 2021 03:21:55 +0000
Message-ID: <110060.c763302355@nixpkgs.nixlore.dev>
In-Reply-To: <110060@nixpkgs.nixlore.dev>
References: <110060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110060#issuecomment-763302355
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I thought about commenting about semantic groupings, though I waffled since they might actually still group well enough by first use. (Though, no--I hadn't noticed how gnarly ffmpeg is).

I guess it might be easier to address with a linter--since it can just complain that the order is wrong and make a human sort out t he comments--as long as it can respect the semantic-grouping concept.

I see occasional chatter about docstrings--I hope a *principled* solution could fit there, if nowhere else.
