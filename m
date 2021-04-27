From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically formatting nixpkgs
Date: Tue, 27 Apr 2021 16:20:54 +0000
Message-ID: <120832.c827737972@nixpkgs.nixlore.dev>
In-Reply-To: <120832@nixpkgs.nixlore.dev>
References: <120832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120832#issuecomment-827737972
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the original reason for bringing this up was due to nitpicky formatting requests pushing away new contributors. Personally, I see there being two options:

1. have a strict linter
2. nitpicky formatting requests should be eliminated

One challenge with the latter option is that the definition of "nitpick" is not very clear.

Personally, I'm a fan of the "explicit over implicit" rule, so I would be in favor of a linter, but I understand the difficulties that would create with things like `git blame`.
