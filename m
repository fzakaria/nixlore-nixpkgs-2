From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: Add 16.20.1 to permittedInsecurePackages in release.nix
Date: Fri, 23 Jun 2023 19:17:57 +0000
Message-ID: <239400.c1604761087@nixpkgs.nixlore.dev>
In-Reply-To: <239400@nixpkgs.nixlore.dev>
References: <239400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239400#issuecomment-1604761087
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although I would prefer to format as much code as possible, it’s nothing critical.

I would love to be able to reformat a lot of the old stuff in nixpkgs, but until we have a blessed formatter, any formatting choices made towards that would be just as arbitrary as the original formatting. This is a pretty central file and it wasn't obvious how much of an improvement the formatting changes were, so it really just makes this more unclear for merge since we don't have much of a policy on formatting and it should have only been a one or two line change

We will be able to enforce formatting changes soon, at least, once RFC101 work is complete. While I'm not directly involved in the RFC, I've been vaguely keeping up with it and there's been a lot of great work on it (so hopefully it won't be much longer, maybe only a couple of months)

Edit: Also, I know the other PR ended up getting merged, but thank you for your contribution regardless :)
