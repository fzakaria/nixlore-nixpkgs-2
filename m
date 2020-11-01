From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sun, 01 Nov 2020 15:39:15 +0000
Message-ID: <102225.c720107628@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#issuecomment-720107628
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Didn't you come to the conclusion that groups on sourcehut are a bit different from all other platforms?

I don't know how they work on github and gitlab, so I can't tell if it is different.

> And if users are confused we can throw an explanation if they pass owner into the fetcher.

That could be a solution, but we are all used to give `owner`, `repo`, `rev` and `sha256` to fetchers. I think it would be annoying to have a fetcher that uses a different naming for one thing, and I would see myself mixing up `owner` and `user`.
It would not be a big deal, especially if it throws a good error, but I see it being annoying.

But if other people think too it should be `user` and `group`, I'm not against it, I just think there are drawbacks.
