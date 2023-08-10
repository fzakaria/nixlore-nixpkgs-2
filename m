From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Thu, 10 Aug 2023 15:38:29 +0000
Message-ID: <248278.c1673469706@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1673469706
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This works for me, although the warning message is of course not very helpful; I guess it is too technically difficult to get option name information for this?

Yeah that was tried in the PR that had to be reverted, mentioned in the PR description

> I presume we have an informative added error context when we access the type? Or it might just print the location of the types.string?
Nope, it's really just the warning that's printed, no locations. But we can't do any better afaik unless we make https://github.com/NixOS/nixpkgs/pull/99132 work again (which I think could be doable if types explicitly specify their recursion), but I don't have the time for that now
